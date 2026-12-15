module

public import FPP3.Braids.PackedTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A polynomial bound on the negative logarithm of confined passage probabilities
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
variable {η : ℝ} {i₀ : RationalStep}

theorem power_prob_floor (hv : 0 < v) (_hK : 0 < K) (hH : 1 ≤ H) (ha : 0 < α)
    (hn : (n:ℝ) ≤ K * H^α) :
    exp (-(K*|log v| + 1) * H^α) ≤ v^n/2 := by
  have he := mul_le_mul_of_nonneg_right hn (abs_nonneg (log v))
  have hg := mul_le_mul_of_nonneg_left (neg_le_abs (log v)) (Nat.cast_nonneg n)
  have hh : log 2 ≤ H^α :=
    (Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)).trans
      ((by norm_num : (2:ℝ)-1 ≤ 1).trans (Real.one_le_rpow hH ha.le))
  rw [← Real.le_log_iff_exp_le (by positivity),Real.log_div (by positivity) (by norm_num),
    Real.log_pow]
  linarith only [he,hg,hh]

theorem confined_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ K α : ℝ, 0 < K ∧ 0 < α ∧ ∀ᶠ H : ℝ in atTop,
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i →
        exp (-K*H^α) ≤ (scaleLaw ν ρ i : Measure RationalField).real
          (ballCrossing 0 1 1 (-H)) := by
  obtain ⟨p,K,α,hp,hK,ha,hh⟩ := packed_tail hρ hr
  refine ⟨K*|log p|+1,α,by positivity,ha,?_⟩
  filter_upwards [hh,eventually_ge_atTop (1:ℝ)] with H hH h₁
  intro ν hν i hi
  obtain ⟨n,hn,he⟩ := hH ν hν i hi
  exact (power_prob_floor hp hK h₁ ha hn).trans he

end FPP3
