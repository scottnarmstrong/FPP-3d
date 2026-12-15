module

public import FPP3.Braids.CompactTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Detecting jointly feasible actions from the individual spatial tests
-/

@[expose] public section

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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω ι V : Type*} [MeasurableSpace Ω] [TopologicalSpace V]
variable {A : ι → Set Ω} {U : ι → Set V} {L : Set V} {ω : Ω}
variable {f : ι → V → RationalTrajectory} {Z₀ : ι → Ω → RationalField}
    {a₀ b₀ : ι → ℚ} {D₀ : ι → ℝ}

def actionTests (L : Set V) (f : ι → V → RationalTrajectory)
    (Z₀ : ι → Ω → RationalField) (a₀ b₀ : ι → ℚ) (D₀ : ι → ℝ) : Set Ω :=
  {ω | ∃ v ∈ L, ∀ i, ActionLe (Z₀ i ω) (f i v) (Icc (a₀ i) (b₀ i)) (a₀ i) (b₀ i) (D₀ i)}

omit [MeasurableSpace Ω] [TopologicalSpace V] in
theorem actionTests_eq (L : Set V) (f : ι → V → RationalTrajectory)
    (Z₀ : ι → Ω → RationalField) (a₀ b₀ : ι → ℚ) (D₀ : ι → ℝ) :
    actionTests L f Z₀ a₀ b₀ D₀ =
      compactTests L (fun i : ι × countableBasis RationalTrajectory => f i.1 ⁻¹' i.2.val)
        (fun i => Z₀ i.1 ⁻¹' actionHit ((f i.1 '' L) ∩ closure i.2.val)
          (Icc (a₀ i.1) (b₀ i.1)) (a₀ i.1) (b₀ i.1) (D₀ i.1)) := by
  ext ω
  constructor
  · rintro ⟨v,hv,h⟩
    exact ⟨v,hv,fun i hi => ⟨f i.1 v,⟨⟨v,hv,rfl⟩,subset_closure hi⟩,h i.1⟩⟩
  rintro ⟨v,hv,h⟩
  exact ⟨v,hv,fun i => actionLe_of_basis (K := f i '' L)
    fun U hu => h (i,U) hu⟩

theorem actionTests_measurable [Countable ι] (hL : IsCompact L)
    (hf : ∀ i, Continuous (f i)) (h : ∀ i, a₀ i < b₀ i)
    (hw : ∀ i, ∃ B H : ℝ, 0 ≤ H ∧ f i '' L ⊆ pathWindow (Icc (a₀ i) (b₀ i)) E B H)
    (hZ : ∀ i, ∀ A : Set RationalField, MeasurableSet[spatialActionInfo E] A →
      MeasurableSet (Z₀ i ⁻¹' A)) (D₀ : ι → ℝ) :
    MeasurableSet (actionTests L f Z₀ a₀ b₀ D₀) := by
  rw [actionTests_eq]
  refine compactTests_measurable hL
    (fun i => (isOpen_of_mem_countableBasis i.2.property).preimage (hf i.1)) ?_
  rintro ⟨i,U⟩
  obtain ⟨B,H,hH,hs⟩ := hw i
  exact hZ i _ (actionHit_spatial (h i) hH
    ((hL.image (hf i)).inter_right isClosed_closure) (inter_subset_left.trans hs) _)

end FPP3
