module

public import FPP3.Braids.EnvelopeBudget
public import FPP3.Braids.TailMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All moments of the common envelope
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


theorem InterpolatedLimit.unitBudget_exp (hν : InterpolatedLimit ν) :
    ∃ B : ℝ, 0 < B ∧ IntegralBound (ν : Measure RationalField)
      (fun X => exp (unitBudget X / B)) (tailMoment 5000) := by
  obtain ⟨K,hK,hh⟩ := hν.unit_envelope_tail
  have hp : 0 < K + 2 := by linarith
  refine ⟨_,mul_pos (by norm_num : (0:ℝ) < 2) hp,
    tail_moment hp (by norm_num) unitBudget_measurable ?_⟩
  intro v hv
  refine (measureReal_mono ?_).trans (hh v hv)
  intro X hx he
  have hk := he.unitBudget_le (mul_nonneg (zero_le_one.trans hK) (by positivity))
  exact hx.not_ge (hk.trans (by linarith only [hv]))

theorem InterpolatedLimit.unitBudget_pow (hν : InterpolatedLimit ν) (n : ℕ) :
    Integrable (fun X => unitBudget X ^ n) (ν : Measure RationalField) := by
  obtain ⟨B,hB,hi⟩ := hν.unitBudget_exp
  refine (hi.1.const_mul (B^n*(n.factorial:ℝ))).mono'
    (unitBudget_measurable.pow_const n).aestronglyMeasurable (ae_of_all _ fun X => ?_)
  have hu := zero_le_one.trans (one_le_unitBudget X)
  have he := Real.pow_div_factorial_le_exp (unitBudget X / B) (div_nonneg hu hB.le) n
  rw [div_pow,div_div] at he
  rw [Real.norm_eq_abs,abs_of_nonneg (pow_nonneg hu n)]
  have hp : 0 < B^n*(n.factorial:ℝ) := by positivity
  exact (div_le_iff₀' hp).mp he

theorem InterpolatedLimit.unitBudget_memLp (hν : InterpolatedLimit ν) :
    MemLp unitBudget 2 (ν : Measure RationalField) :=
  (memLp_two_iff_integrable_sq unitBudget_measurable.aestronglyMeasurable).mpr
    (hν.unitBudget_pow 2)

theorem freeMinimum_memLp (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (p : BraidSpace) :
    MemLp (fun X => freeMinimum X ℓ p) 2 (ν : Measure RationalField) := by
  refine ((hν.unitBudget_memLp.add (memLp_const ‖p‖)).add (memLp_const 2)).mono
    (freeMinimum_measurable ℓ p).aestronglyMeasurable ?_
  filter_upwards [hν.unit_budget] with X hX
  rw [Real.norm_eq_abs,Real.norm_eq_abs]
  exact (freeMinimum_abs hX hℓ (le_refl ‖p‖)).trans (le_abs_self _)

end FPP3
