module

public import FPP3.Braids.MarkExterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The conditional mark has bounded expected multiplicity
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}


noncomputable def markRenewal (ν : ProbabilityMeasure RationalField) (r : ℚ) (W H : ℝ)
    (y : MarkCenter) : Kernel RationalField RationalField :=
  renewal (ν : Measure RationalField) (markExterior_le r W H y)

instance markRenewal_markov (ν : ProbabilityMeasure RationalField) (r : ℚ) (W H : ℝ)
    (y : MarkCenter) : IsMarkovKernel (markRenewal ν r W H y) := by
  unfold markRenewal
  infer_instance

def probableMark (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p q : BraidSpace) (K B : ℝ)
    (r : ℚ) (W H c : ℝ) (y : MarkCenter) : Set RationalField :=
  probable (ν : Measure RationalField) (markExterior_le r W H y) c
    (measuredMeeting ℓ p q K B r W y)

theorem measurableSet_probableMark (ν : ProbabilityMeasure RationalField)
    (ℓ : ℝ) (p q : BraidSpace) (K B : ℝ) (r : ℚ) (W H c : ℝ) (y : MarkCenter) :
    MeasurableSet[markExterior r W H y] (probableMark ν ℓ p q K B r W H c y) :=
  measurableSet_probable _ _ _ (measurableSet_measuredMeeting _ _ _ _ _ _ _ _)

theorem probableMark_count (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hK : 0 ≤ K) (hB : 0 ≤ B)
    (hr : 0 < r) (hW : 0 < W) (hc : 0 < c) (p q : BraidSpace)
    (hD : MeasurableSet D₁) (hD' : ∀ y ∈ G, MeasurableSet[markExterior r W H y] D₁) :
    ∑ y ∈ G, (ν : Measure RationalField).real (D₁ ∩ probableMark ν ℓ p q K B r W H c y) ≤
      markingCost B/c * (ν : Measure RationalField).real D₁ :=
  conditional_count (markExterior_le r W H) hc hD hD'
    (measurableSet_measuredMeeting ℓ p q K B r W) (marked_overlap hν hℓ hK hB hr hW p q G)

theorem probableMark_total (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hK : 0 ≤ K) (hB : 0 ≤ B)
    (hr : 0 < r) (hW : 0 < W) (hc : 0 < c) (p q : BraidSpace) (G : Finset MarkCenter)
    (H : ℝ) :
    ∑ y ∈ G, (ν : Measure RationalField).real (probableMark ν ℓ p q K B r W H c y) ≤
      markingCost B/c := by
  simpa only [univ_inter,probReal_univ,mul_one] using
    probableMark_count (G:=G) (H:=H) hν hℓ hK hB hr hW hc p q MeasurableSet.univ
      (fun _ _ => MeasurableSet.univ)

end FPP3
