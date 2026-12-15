module

public import FPP3.Prism.LargeRegret
public import FPP3.Prism.Parameters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vanishing of the normalized information cost
-/

public section

open Real Filter
open scoped Topology
namespace FPP3

variable {E K L η θ : ℝ} {a b : ℕ → ℝ}

theorem driftBudget_ratio (hK : 0 < K) (E η θ L : ℝ) :
    driftBudget E η θ K L/K =
      512*√((1+1/K)*(L/K)*E) + (65536/η + 140000/θ)*(L/K) := by
  have he : (1+1/K)*(L/K)*E = ((K+1)*L*E)/K^2 := by field_simp
  rw [he,sqrt_div' _ (sq_nonneg _),sqrt_sq hK.le,driftBudget,add_div,
    mul_div_assoc,mul_div_assoc]

theorem tendsto_regretBudget (ha : Tendsto a atTop atTop)
    (hb : Tendsto (fun j => b j / a j) atTop (𝓝 0)) (E η θ : ℝ) :
    Tendsto (fun j => regretBudget E η θ (a j) (b j)) atTop (𝓝 0) := by
  have hi : Tendsto (fun j => 1/a j) atTop (𝓝 0) := tendsto_const_nhds.div_atTop ha
  have hh : Tendsto (fun j => 16/a j) atTop (𝓝 0) := tendsto_const_nhds.div_atTop ha
  have he := hh.add ((((((hi.const_add 1).mul hb).mul_const E).sqrt.const_mul 512).add
    (hb.const_mul (65536/η+140000/θ))).const_mul 38400)
  simp only [add_zero,mul_zero,zero_mul,sqrt_zero] at he
  refine he.congr' ?_
  filter_upwards [ha.eventually (eventually_gt_atTop 0)] with j hj
  rw [regretBudget,driftBudget_ratio hj]

theorem tendsto_information_budget (hn : Tendsto a atTop atTop)
    (hsmall : Tendsto (fun j => log (b j) / (scaleCount (a j):ℝ)) atTop (𝓝 0)) :
    Tendsto (fun j => (12+1600*log (b j))/(scaleCount (a j):ℝ)) atTop (𝓝 0) := by
  have hi : Tendsto (fun j => 12/(scaleCount (a j):ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_scaleCount.comp hn)
  have he := hi.add (hsmall.const_mul 1600)
  rw [mul_zero,add_zero] at he
  simpa only [add_div,mul_div_assoc] using he

end FPP3
