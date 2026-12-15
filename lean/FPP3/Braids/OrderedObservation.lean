module

public import FPP3.Braids.CompactSeparation
public import Mathlib.MeasureTheory.Measure.RegularityCompacts
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Robust cylinder approximation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J : Type*} {x y : ι → ℝ} {K L : Set (ι → ℝ)}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A : Set Ω} {G : Ω → ι → ℝ} {ε : ℝ}

theorem polish_observation [Countable ι] [StandardBorelSpace Ω] (hG : Measurable G) :
    ∃ _ : TopologicalSpace Ω, BorelSpace Ω ∧ PolishSpace Ω ∧ Continuous G := by
  let := upgradeStandardBorel Ω
  obtain ⟨t,hle,hc,hp⟩ := hG.exists_continuous
  refine ⟨t,?_,hp,hc⟩
  constructor
  rw [eq_borel_upgradeStandardBorel Ω,borel_eq_borel_of_le hp _ hle]
  infer_instance

theorem compact_trace [Countable ι] [StandardBorelSpace Ω] [IsFiniteMeasure P]
    (hG : Measurable G) (hA : MeasurableSet A) (hε : 0 < ε) :
    ∃ K : Set (ι → ℝ), IsCompact K ∧ K ⊆ G '' A ∧
      P.real {ω | ω ∈ A ∧ G ω ∉ K} ≤ ε := by
  obtain ⟨t,hb,hp,hc⟩ := polish_observation hG
  let : TopologicalSpace Ω := t
  let : BorelSpace Ω := hb
  let : PolishSpace Ω := hp
  obtain ⟨S,hs,hS,h⟩ := hA.exists_isCompact_sdiff_lt (measure_ne_top P A)
    (ENNReal.ofReal_pos.mpr hε).ne'
  refine ⟨G '' S,hS.image hc,image_mono hs,?_⟩
  refine (measureReal_mono (s₂ := A \ S) ?_).trans
    ((ENNReal.toReal_mono ENNReal.ofReal_ne_top h.le).trans_eq (ENNReal.toReal_ofReal hε.le))
  exact fun ω hω => ⟨hω.1,fun hs => hω.2 (mem_image_of_mem _ hs)⟩

def LowerObservation {Ω ι : Type*} (G : Ω → ι → ℝ) (A : Set Ω) : Prop :=
  ∀ ω η, G ω ≤ G η → η ∈ A → ω ∈ A

omit [MeasurableSpace Ω] in
theorem ordered_observation (hl : LowerObservation G A)
    (hK : IsCompact K) (hL : IsCompact L) (hk : K ⊆ G '' A) (hl' : L ⊆ G '' Aᶜ) :
    ∃ F : LowerCylinder ι, K ⊆ cylinderPass F ∧ L ⊆ cylinderReject F := by
  refine compact_separation hK hL ?_
  intro x hx y hy
  obtain ⟨η,hη,rfl⟩ := hk hx
  obtain ⟨ω,hω,rfl⟩ := hl' hy
  exact fun h => hω (hl ω η h hη)

omit [MeasurableSpace Ω] in
theorem cylinder_observation (G : Ω → ι → ℝ) (F : LowerCylinder ι) :
    LowerObservation G (G ⁻¹' cylinderPass F) :=
  fun _ _ h h' => cylinderPass_lower F h h'

theorem cylinder_approximation [Countable ι] [StandardBorelSpace Ω] [IsFiniteMeasure P]
    (hG : Measurable G) (hA : MeasurableSet A) (hl : LowerObservation G A) (hε : 0 < ε) :
    ∃ (F : LowerCylinder ι) (D : Set Ω), MeasurableSet D ∧ P.real D ≤ ε ∧
      (∀ ω ∉ D, ω ∈ A → G ω ∈ cylinderPass F) ∧
      (∀ ω ∉ D, ω ∉ A → G ω ∈ cylinderReject F) := by
  obtain ⟨K,hK,hk,he⟩ := compact_trace (P := P) hG hA (half_pos hε)
  obtain ⟨L,hL,hℓ,he'⟩ := compact_trace (P := P) hG hA.compl (half_pos hε)
  obtain ⟨F,hF,hF'⟩ := ordered_observation hl hK hL hk hℓ
  let D := {ω | ω ∈ A ∧ G ω ∉ K} ∪ {ω | ω ∈ Aᶜ ∧ G ω ∉ L}
  have hm : MeasurableSet D := (hA.inter (hG hK.isClosed.measurableSet).compl).union
    (hA.compl.inter (hG hL.isClosed.measurableSet).compl)
  refine ⟨F,D,hm,(measureReal_union_le _ _).trans ((add_le_add he he').trans_eq (add_halves _)),?_,?_⟩
  · intro ω hd hω
    exact hF (Classical.byContradiction fun hn => hd (Or.inl ⟨hω,hn⟩))
  · intro ω hd hω
    exact hF' (Classical.byContradiction fun hn => hd (Or.inr ⟨hω,hn⟩))

end FPP3
