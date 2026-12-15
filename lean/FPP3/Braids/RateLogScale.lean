module

public import FPP3.Braids.FirstFastStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing between multiplicative levels and logarithmic increments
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
variable {I A : ℝ → ℝ} {S T U V L ξ ζ : ℝ}

noncomputable def logScale (I : ℝ → ℝ) (t : ℝ) : ℝ := log (I (exp t))

theorem RateGrowth.positive (h : RateGrowth I K α T) (ht : T ≤ exp t) :
    0 < I (exp t) := (half_pos (exp_pos _)).trans_le (h.2 _ ht).1

theorem RateGrowth.on_log_scale (h : RateGrowth I K α T) (hK : 0 < K) (hL : T ≤ exp L) :
    LogGrowth (FPP3.logScale I) α (max (log 2) (log K)) L := by
  constructor
  · intro x hx y _ hxy
    exact Real.log_le_log (h.positive (hL.trans (exp_le_exp.mpr hx))) (h.1 (exp_le_exp.mpr hxy))
  intro t ht
  have he := hL.trans (exp_le_exp.mpr ht)
  obtain ⟨hl,hu⟩ := h.2 _ he
  have h₁ := Real.log_le_log (half_pos (exp_pos _)) hl
  have h₂ := Real.log_le_log (h.positive he) hu
  rw [Real.log_div (exp_pos _).ne' (by norm_num),Real.log_exp] at h₁
  rw [Real.log_mul hK.ne' (by positivity),Real.log_rpow (exp_pos _),Real.log_exp] at h₂
  unfold FPP3.logScale
  constructor
  · exact (sub_le_sub_left (le_max_left _ _) t).trans h₁
  · exact h₂.trans ((add_comm _ _).trans_le (add_le_add_right (le_max_right _ _) _))

theorem RateGrowth.backward (h : RateGrowth I K α T)
    (ht : T ≤ exp (t-ξ)) (hξ : 0 < ξ)
    (hε : 1-2*ε = exp (-ξ))
    (hstep : logScale I t - logScale I (t-ξ) ≤ log (4/3)) :
    3/4*I (exp t) ≤ I ((1-2*ε)*exp t) := by
  have ht' := ht.trans (exp_le_exp.mpr (sub_le_self t hξ.le))
  unfold FPP3.logScale at hstep
  rw [← Real.log_div (h.positive ht').ne' (h.positive ht).ne',
    Real.log_le_log_iff (div_pos (h.positive ht') (h.positive ht)) (by norm_num),
    div_le_iff₀ (h.positive ht)] at hstep
  rw [hε,mul_comm (exp _),← exp_add,← sub_eq_add_neg]
  linarith only [hstep]

theorem RateGrowth.forward (h : RateGrowth I K α T)
    (ht : T ≤ exp t) (hδ : 0 < δ)
    (hζ : 1+ζ/2 = exp δ)
    (hstep : δ/2 ≤ logScale I (t+δ)-logScale I t) :
    exp (δ/2) * I (exp t) ≤ I ((1+ζ/2)*exp t) := by
  have ht' := ht.trans (exp_le_exp.mpr (le_add_of_nonneg_right hδ.le))
  unfold FPP3.logScale at hstep
  rw [← Real.log_div (h.positive ht').ne' (h.positive ht).ne',
    Real.le_log_iff_exp_le (div_pos (h.positive ht') (h.positive ht)),
    le_div_iff₀ (h.positive ht)] at hstep
  rwa [hζ,mul_comm (exp δ),← exp_add]

end FPP3
