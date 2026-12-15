module

public import FPP3.Braids.MismatchPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A cubic error per hat from sixteenth-power exceptional probabilities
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem difference_power {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F G A : Ω → ℝ} (hi : Integrable F P) (hj : Integrable G P)
    (ha : Integrable (fun x => (A x)^2) P) (hR : 0 < R)
    (h : ∀ᵐ x ∂P, |F x| + |G x| ≤ R^5*A x)
    (he : P.real {x | F x ≠ G x} ≤ 1 / R^16) :
    |(∫ x, F x ∂P) - ∫ x, G x ∂P| ≤ (1 + ∫ x, (A x)^2 ∂P) / R^3 := by
  have hh : Integrable (fun x => (R^5*A x)^2) P := by
    simpa only [mul_pow] using ha.const_mul ((R^5)^2)
  have ht := difference_integral (A:=fun x => R^5*A x) hi hj hh (by positivity : 0 ≤ R^13) h
  simp only [mul_pow,integral_const_mul] at ht
  refine (mul_le_mul_iff_right₀ (by positivity : 0 < R^13)).mp (ht.trans ?_)
  refine (add_le_add (mul_le_mul_of_nonneg_right he (sq_nonneg _)) le_rfl).trans_eq ?_
  field_simp

noncomputable def residualMoment (ν : ProbabilityMeasure RationalField) (t : ℝ) :=
  1 + ∫ X, (residualBudget t (unitBudget X))^2 ∂(ν : Measure RationalField)

theorem residualMoment_finite (hν : InterpolatedLimit ν) (ht : 0 ≤ t) :
    Integrable (fun X => (residualBudget t (unitBudget X))^2) (ν : Measure RationalField) :=
  (memLp_two_iff_integrable_sq (residualBudget_memLp hν ht).aestronglyMeasurable).mp
    (residualBudget_memLp hν ht)

end FPP3
