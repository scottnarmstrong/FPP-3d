module

public import FPP3.Braids.CylinderConvergence
public import FPP3.Braids.PairedApproximation
public import FPP3.Braids.PositiveExpansion
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint lists under monotone observation limits
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω J : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A B A' B' : J → Set Ω} {D E : Set Ω} {ε : ℝ}
variable {ι I : Type*} {G H : J → Ω → ι → ℝ}
    {F F' : J → LowerCylinder ι}
variable {Z Z' : ℕ → J → Ω → ι → ℝ}

theorem cylinder_list [Fintype J] [Countable ι] [StandardBorelSpace Ω] [IsFiniteMeasure P]
    (hG : ∀ j, Measurable (G j)) (hA : ∀ j, MeasurableSet (A j))
    (hl : ∀ j, LowerObservation (G j) (A j)) (hε : 0 < ε)
    (hZ : ∀ n j, Measurable (Z n j))
    (ht : ∀ j, ∀ᵐ ω ∂P, Tendsto (fun n => Z n j ω) atTop (𝓝 (G j ω))) :
    ∃ F : J → LowerCylinder ι, ∀ᶠ n in atTop, ∃ D : Set Ω, P.real D ≤ ε ∧
      ListAgreement D A (fun j => Z n j ⁻¹' cylinderPass (F j)) := by
  have he : 0 < ε / ((Fintype.card J:ℝ)+1) := by positivity
  choose F hF using fun j => cylinder_convergence
    (hG j) (hA j) (hl j) he (fun n => hZ n j) (ht j)
  refine ⟨F,?_⟩
  filter_upwards [eventually_all.mpr hF] with n hn
  exact list_error hε hn

def PositiveLimit {Ω J ι : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (G H : J → Ω → ι → ℝ) : Prop :=
  ∃ Z Z' : ℕ → J → Ω → ι → ℝ,
    (∀ n, PositiveExpansion P (Z n) (Z' n)) ∧
    (∀ j, ∀ᵐ ω ∂P, Tendsto (fun n => Z n j ω) atTop (𝓝 (G j ω))) ∧
    (∀ j, ∀ᵐ ω ∂P, Tendsto (fun n => Z' n j ω) atTop (𝓝 (H j ω)))

theorem positive_list_bound [Fintype J] [Countable ι] [StandardBorelSpace Ω]
    [IsProbabilityMeasure P] (hG : ∀ j, Measurable (G j)) (hH : ∀ j, Measurable (H j))
    (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j))
    (ha : ∀ j, LowerObservation (G j) (A j)) (hb : ∀ j, LowerObservation (H j) (B j))
    (h : PositiveLimit P G H) (hε : 0 < ε) :
    ∃ (A' B' : J → Set Ω) (D E : Set Ω),
      P.real D ≤ ε ∧ P.real E ≤ ε ∧ ListAgreement D A A' ∧ ListAgreement E B B' ∧
        P.real (commonEvent A' B') ≤ (P.prod P).real (pairedEvent A' B') := by
  obtain ⟨Z,Z',he,ht,ht'⟩ := h
  obtain ⟨F,hF⟩ := cylinder_list hG hA ha hε (fun n => (he n).measurable.1) ht
  obtain ⟨F',hF'⟩ := cylinder_list hH hB hb hε (fun n => (he n).measurable.2) ht'
  obtain ⟨n,⟨D,hD,hd⟩,⟨E,hE,he'⟩⟩ := (hF.and hF').exists
  exact ⟨_,_,D,E,hD,hE,hd,he',expanded_bound (he n) F F'⟩

theorem positive_pair [Fintype J] [Countable ι] [StandardBorelSpace Ω]
    [IsProbabilityMeasure P] (hG : ∀ j, Measurable (G j)) (hH : ∀ j, Measurable (H j))
    (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j))
    (ha : ∀ j, LowerObservation (G j) (A j)) (hb : ∀ j, LowerObservation (H j) (B j))
    (h : PositiveLimit P G H) :
    P.real (commonEvent A B) ≤ (P.prod P).real (pairedEvent A B) :=
  paired_approximation (fun _ hε => positive_list_bound hG hH hA hB ha hb h hε)

theorem PositiveExpansion.precomp {K : Type*} (h : PositiveExpansion P G H) (f : K → J) :
    PositiveExpansion P (G ∘ f) (H ∘ f) := by
  obtain ⟨I,hI,μ,hμ,V,U,W,hV,hu,hw,hm,hm',hd,hG,hH⟩ := h
  exact ⟨I,hI,μ,hμ,V,U ∘ f,W ∘ f,hV,fun j => hu (f j),fun j => hw (f j),
    fun j => hm (f j),fun j => hm' (f j),fun j => hd (f j),fun j => hG (f j),fun j => hH (f j)⟩

theorem PositiveLimit.precomp {K : Type*} (h : PositiveLimit P G H) (f : K → J) :
    PositiveLimit P (G ∘ f) (H ∘ f) := by
  obtain ⟨Z,Z',he,ht,ht'⟩ := h
  exact ⟨fun n => Z n ∘ f,fun n => Z' n ∘ f,fun n => (he n).precomp f,
    fun j => ht (f j),fun j => ht' (f j)⟩

theorem countable_pair [Countable J] [Countable ι] [StandardBorelSpace Ω]
    [IsProbabilityMeasure P] (hG : ∀ j, Measurable (G j)) (hH : ∀ j, Measurable (H j))
    (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j))
    (ha : ∀ j, LowerObservation (G j) (A j)) (hb : ∀ j, LowerObservation (H j) (B j))
    (h : PositiveLimit P G H) :
    P.real (commonEvent A B) ≤ (P.prod P).real (pairedEvent A B) := by
  classical
  let E := fun I : Finset J => commonEvent (J := I) (A ∘ Subtype.val) (B ∘ Subtype.val)
  have he : commonEvent A B = ⋃ I, E I := by
    ext x
    constructor
    · rintro ⟨j,hj,hj'⟩
      exact mem_iUnion.mpr ⟨{j},⟨j,by simp⟩,hj,hj'⟩
    · intro hx
      obtain ⟨I,j,hj,hj'⟩ := mem_iUnion.mp hx
      exact ⟨j.val,hj,hj'⟩
  have hm : Monotone E := by
    rintro I I' hI x ⟨j,hj,hj'⟩
    exact ⟨⟨j.val,hI j.property⟩,hj,hj'⟩
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _),he,hm.measure_iUnion]
  refine iSup_le fun I => ?_
  have hi := positive_pair (A := A ∘ (Subtype.val : I → J)) (B := B ∘ Subtype.val)
    (fun j => hG j.val) (fun j => hH j.val) (fun j => hA j.val) (fun j => hB j.val)
    (fun j => ha j.val) (fun j => hb j.val) (h.precomp Subtype.val)
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _)] at hi
  refine hi.trans (measure_mono ?_)
  rintro z ⟨j,hj,hj'⟩
  exact ⟨j.val,hj,hj'⟩

end FPP3
