module

public import FPP3.Braids.SubrecordDuration
public import FPP3.Braids.PriceSuppression
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform fractions for a smaller record at a logarithmic depth
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}


theorem adjustment_duration (hT : 4*C ≤ exp (T/10)) (hC : 1 ≤ C) (hZ : 0 < Z)
    (h : exp (-T)^((3:ℝ)/5-1/10) ≤ (4*C)*Z^((1:ℝ)/5-1/10)) :
    exp (-(6*T)) ≤ Z := by
  by_contra! hh
  have he := Real.rpow_lt_rpow hZ.le hh (by norm_num : (0:ℝ) < 1/5-1/10)
  have hc : 0 < 4*C := by linarith only [hC]
  have ht := (h.trans_lt (mul_lt_mul_of_pos_left he hc)).trans_le
    (mul_le_mul_of_nonneg_right hT (by positivity))
  rw [← Real.exp_mul,← Real.exp_mul,← exp_add,exp_lt_exp] at ht
  linarith only [ht]

theorem adjustment_price (hT : 4*C ≤ exp (T/10)) (ht : 0 ≤ T)
    (hZ : 0 < Z) (hz : Z ≤ exp (-T)) (hq : 0 < Q) (hU : 0 < U)
    (h : Z^((3:ℝ)/5)*Q ≤ 2*C*U) :
    Z*Q ≤ exp (-(T/5))*U := by
  have he := Real.rpow_le_rpow hZ.le hz (by norm_num : (0:ℝ) ≤ 2/5)
  rw [← Real.exp_mul] at he
  have hh : Z = Z^((2:ℝ)/5) * Z^((3:ℝ)/5) := by
    rw [← Real.rpow_add hZ,show (2:ℝ)/5+3/5 = 1 by norm_num,Real.rpow_one]
  rw [hh,mul_assoc]
  refine (mul_le_mul he h (by positivity) (exp_pos _).le).trans ?_
  have h₁ : 2*C ≤ exp (T/10) := by linarith only [hT,exp_pos (T/10)]
  rw [← mul_assoc]
  refine mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_left h₁ (exp_pos _).le).trans ?_) hU.le
  rw [← exp_add,exp_le_exp]
  linarith only [ht]

theorem gauge_at_fraction (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hs : 0 < u) (hst : u ≤ v) (hv : v ≤ 1) :
    gaugeEnvelope ν ρ u ≤ (u/v)^ρ * gaugeEnvelope ν ρ v := by
  have he := gaugeEnvelope_ratio hν hr hs hst hv
  have hv' := hs.trans_le hst
  rw [← inv_div v u,Real.inv_rpow (by positivity : 0 ≤ v/u),inv_mul_eq_div,
    le_div_iff₀ (by positivity),mul_comm]
  exact he

end FPP3
