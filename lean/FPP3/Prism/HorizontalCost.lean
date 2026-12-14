module

public import FPP3.Prism.PlaneLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform smallness of the horizontal error on the record scales
-/

public section

open Real

namespace FPP3

variable {n B r S d b : ℝ}

theorem budget_alignment_cost (hn : 100 ≤ n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hBn : B ^ 11000 ≤ n) (hd : 0 ≤ d) (hd' : d ≤ 2/n) :
    d * priceRange (B^1100) (1/n^100) ≤ 1 / log n ^ 100 := by
  have hn' : 0 < n := by linarith
  have hl : 1 ≤ log n := by linarith
  have hb := hl.trans hB
  have hp := zero_lt_one.trans_le hb
  refine (mul_le_mul_of_nonneg_left (budget_price_range hn' hL hB) hd).trans ?_
  refine (mul_le_mul_of_nonneg_right hd' (pow_pos hp _).le).trans ?_
  refine le_trans ?_ (reciprocal_power_mono hl hB (show 100 ≤ 100 by decide))
  rw [div_mul_eq_mul_div,div_le_div_iff₀ hn' (by positivity),one_mul,mul_assoc,← pow_add]
  exact (absorb_power hb (by linarith) (by decide)).trans hBn

theorem horizontal_cost (hn : 100 ≤ n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hBn : B ^ 11000 ≤ n) (hd : 0 ≤ d) (hd' : d ≤ 2/n)
    (hb : 4*b + 3 ≤ log n) (hr : 0 ≤ r) (hr' : r^2 ≤ n) (hS : 1/log n ^ 6 ≤ S) :
    (1/n + (4*b+2)*tripMesh n + d * priceRange (B^1100) (1/n^100) +
       r * priceRange (B^1100) (1/n^100) / (planeIndices n).card) / S ≤
      1 / (scaleCount n : ℝ) := by
  have hn' : 0 < n := by linarith
  have hl : 1 ≤ log n := by linarith
  have hp := zero_lt_one.trans_le hl
  have hs := (one_div_pos.mpr (pow_pos hp 6)).trans_le hS
  have hc := scaleCount_comparison hn' hL
  have hk := hp.trans_le hc.1
  have h₁ := mesh_cost_small (show 100 ≤ log n by linarith) hB
    ((pow_le_pow_right₀ (hl.trans hB) (by decide : 1100 ≤ 11000)).trans hBn) hb
  have h₂ := budget_alignment_cost hn hL hB hBn hd hd'
  have h₃ := plane_loss hn hL hB hBn hr hr' ((budget_price_range hn' hL hB).trans
    (pow_le_pow_right₀ (hl.trans hB) (by decide : 1102 ≤ 1110)))
  have ht := reciprocal_power_mono hl (le_refl _) (by decide : 90 ≤ 100)
  refine (div_le_div_of_nonneg_right
    (add_le_add (add_le_add h₁ (h₂.trans ht)) (h₃.trans ht)) hs.le).trans ?_
  rw [← add_div,← add_div,div_le_div_iff₀ hs hk,one_mul]
  refine le_trans ?_ hS
  rw [div_mul_eq_mul_div,div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  refine (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hc.2 (by norm_num : (0 : ℝ) ≤ 1+1+1)) (pow_pos hp 6).le).trans ?_
  rw [← mul_assoc (1+1+1 : ℝ) 2 (log n),mul_assoc ((1+1+1 : ℝ)*2) (log n),← pow_succ']
  exact absorb_power hl (by linarith) (by decide)

end FPP3
