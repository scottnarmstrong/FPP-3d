module

public import FPP3.Prism.RegretBudget
public import FPP3.Prism.PlaneLoss
public import FPP3.Prism.ArrayRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Converting the elementary errors to a common per-entry tolerance
-/

public section

open Real Finset Set
namespace FPP3

variable {n B r h x S β : ℝ} {k j J : ℕ}

theorem small_scale_error (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B) :
    1/B^40 ≤ (1/((scaleCount n):ℝ)^2) := by
  have hl : 1 ≤ log n := by linarith
  have hp := zero_lt_one.trans_le hl
  obtain ⟨hlk,hku⟩ := scaleCount_comparison hn hL
  have hk := hp.trans_le hlk
  apply one_div_le_one_div_of_le (pow_pos hk 2)
  have he := pow_le_pow_left₀ hk.le hku 2
  rw [mul_pow] at he
  refine he.trans ?_
  exact (absorb_power hl (by linarith : (2:ℝ)^2 ≤ log n) (by decide : 2+1 ≤ 40)).trans
    (pow_le_pow_left₀ hp.le hB _)

theorem normalized_scale_error (hn : 0 < n) (hL : 2048 ≤ log n)
    (hx : x ≤ 4/log n^90) (hs : 1/log n^6 ≤ S) :
    x/S ≤ (1/((scaleCount n):ℝ)^2) := by
  have hl : 1 ≤ log n := by linarith
  have hp := zero_lt_one.trans_le hl
  obtain ⟨hlk,hku⟩ := scaleCount_comparison hn hL
  have hk := hp.trans_le hlk
  refine le_trans ?_ (small_scale_error hn hL le_rfl)
  have hsp := (one_div_pos.mpr (pow_pos hp _)).trans_le hs
  rw [div_le_iff₀ hsp]
  refine hx.trans (le_trans ?_ (mul_le_mul_of_nonneg_left hs (by positivity)))
  rw [one_div_mul_one_div,← pow_add,div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  exact absorb_power hl (by linarith) (by decide)

theorem exposure_small (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B) (hBn : B^11000 ≤ n)
    (hk : k ∈ exposureLevels n) :
    √(exposureVariance k) ≤ 1/B^500 := by
  have hl : 1 ≤ log n := by linarith
  obtain ⟨_,hr,_,_,hp⟩ := first_level_conditions hn hL hB hBn hk
  exact root_observation_small (hl.trans hB) hr
    (hp.trans ((one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hl)).trans_eq one_div_one))

end FPP3
