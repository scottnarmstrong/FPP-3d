module

public import FPP3.Braids.CompactObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variable action budgets as observations of an interior field
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}


theorem actionHit_interior {L : Set RationalTrajectory} (hab : a < b)
    (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t) (hH : 0 ≤ H) (hL : IsCompact L)
    (h : L ⊆ pathWindow (Icc a b) E B H) (D : ℝ) :
    MeasurableSet[interiorInfo s t E] (actionHit L (Icc a b) a b D) :=
  MeasurableSpace.measurableSet_generateFrom
    ⟨actionHit_spatial hab hH hL h D,actionHit_restrict hs ht L D,actionHit_lower _ _ _ _ _⟩

theorem action_rational_tests {K : Set RationalTrajectory} (hw : w ∈ K) :
    ActionLe X w (Icc a b) a b D ↔
      ∀ i : countableBasis RationalTrajectory × ℚ, w ∈ i.1.val ∧ D < i.2 →
        X ∈ actionHit (K ∩ closure i.1.val) (Icc a b) a b i.2 := by
  constructor
  · intro h i hi
    exact ⟨w,⟨hw,subset_closure hi.1⟩,h.raise hi.2.le⟩
  intro h L hL
  by_contra! hh
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn hh
  have he : ActionLe X w (Icc a b) a b q :=
    actionLe_of_basis (K := K) fun W hw => h (W,q) ⟨hw,hq⟩
  exact hq'.not_ge (he L hL)

theorem CompactObservation.action {Z : Ω → RationalField} {f : U → RationalTrajectory}
    {d : U → ℝ} (hf : Continuous f) (hd : Continuous d)
    (hab : a < b) (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t) (hH : 0 ≤ H)
    (hw : f '' L ⊆ pathWindow (Icc a b) E B H)
    (hZ : ∀ A : Set RationalField, MeasurableSet[interiorInfo s t E] A →
      MeasurableSet (Z ⁻¹' A)) :
    CompactObservation L (fun ω z => ActionLe (Z ω) (f z) (Icc a b) a b (d z)) := by
  refine ⟨fun _ => (actionLe_epigraph_closed _ _ _).preimage
    ((continuous_const.prodMk hf).prodMk hd),?_⟩
  intro K hK hk
  let T := countableBasis RationalTrajectory × ℚ
  let V (i : T) := (f ⁻¹' i.1.val) ∩ {z | d z < i.2}
  let A (i : T) := Z ⁻¹' actionHit ((f '' K) ∩ closure i.1.val) (Icc a b) a b i.2
  have he : {ω | ∃ z ∈ K, ActionLe (Z ω) (f z) (Icc a b) a b (d z)} =
      compactTests K V A := by
    ext ω
    constructor
    · rintro ⟨z,hz,h⟩
      exact ⟨z,hz,(action_rational_tests (mem_image_of_mem f hz)).mp h⟩
    rintro ⟨z,hz,h⟩
    exact ⟨z,hz,(action_rational_tests (mem_image_of_mem f hz)).mpr h⟩
  rw [he]
  refine compactTests_measurable hk (fun i =>
    ((isOpen_of_mem_countableBasis i.1.property).preimage hf).inter
      (isOpen_lt hd continuous_const)) ?_
  intro i
  exact hZ _ (actionHit_interior hab hs ht hH ((hk.image hf).inter_right isClosed_closure)
    (inter_subset_left.trans ((image_mono hK).trans hw)) _)

end FPP3
