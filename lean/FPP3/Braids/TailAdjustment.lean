module

public import FPP3.Braids.UniformCellMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Normalizing the prefactor in the cell tails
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {U V : Ω → ℝ}

theorem tail_of_exponential [IsProbabilityMeasure P]
    (h : IntegralBound P (fun ω => exp (U ω)) K) (v : ℝ) :
    P.real {ω | v ≤ U ω} ≤ K * exp (-v) := by
  have hh := (mul_meas_ge_le_integral_of_nonneg (ae_of_all _ fun _ => (exp_pos _).le)
    h.1 (exp v)).trans h.2
  simp only [exp_le_exp] at hh
  rw [exp_neg,← div_eq_mul_inv]
  exact (le_div_iff₀ (exp_pos v)).mpr ((mul_comm _ _).trans_le hh)

theorem normalize_tail [IsProbabilityMeasure P] (hK : 0 < K) (hC : 1 ≤ C)
    (h : ∀ v : ℝ, 0 ≤ v → P.real {ω | K * (1+v) < U ω} ≤ C*exp (-v))
    (v : ℝ) :
    P {ω | (4 + 2*log C)*K*v ≤ U ω} ≤ ENNReal.ofReal (2*exp (-v)) := by
  by_cases hv : v ≤ 1/2
  · have hh : 1 ≤ 2*exp (-v) := by linarith only [Real.add_one_le_exp (-v),hv]
    exact (prob_le_one).trans ((ENNReal.ofReal_one.symm).trans_le (ENNReal.ofReal_le_ofReal hh))
  have hv' : 1/2 < v := lt_of_not_ge hv
  have he := log_nonneg hC
  have hu : 1+(v+log C) < (4+2*log C)*v := by
    nlinarith only [hv',mul_nonneg he (sub_nonneg.mpr hv'.le)]
  have hg := (mul_lt_mul_of_pos_left hu hK).trans_eq
    (show K*((4+2*log C)*v) = (4+2*log C)*K*v by ring)
  have hh := h (v+log C) (by linarith)
  rw [neg_add,exp_add,exp_neg (log _),exp_log (zero_lt_one.trans_le hC),
    mul_left_comm,mul_inv_cancel₀ (zero_lt_one.trans_le hC).ne',mul_one] at hh
  have hd := ENNReal.ofReal_le_ofReal (hh.trans
    (le_mul_of_one_le_left (exp_pos _).le (by norm_num : (1:ℝ) ≤ 2)))
  rw [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at hd
  exact (measure_mono (fun _ hx => hg.trans_le hx)).trans hd

end FPP3
