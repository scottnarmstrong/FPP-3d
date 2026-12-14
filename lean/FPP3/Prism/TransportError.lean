module

public import FPP3.Prism.ArrayTransport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vanishing finite error terms along a subpower sequence
-/

public section

open Real Filter
open scoped Topology

namespace FPP3

theorem lastRow_loss {n B η : ℝ} (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B)
    (hBn : B^11000 ≤ n)
    (hη : 1 ≤ η*B^1100) (hη' : η ≤ 1) :
    (lastRow n B η : ℝ)/log n^100 ≤ 4422 / log n := by
  obtain ⟨_,_,hB,_,hb,hbn,_⟩ := row_scale_bounds hn hL hlog hBn
  have hh := (lastRow_bound hn hL hB hη hη').trans
    (mul_le_mul_of_nonneg_left (log_le_log (zero_lt_one.trans_le hb) hbn) (by norm_num))
  have hl : 1 ≤ log n := by linarith
  have hp := zero_lt_one.trans_le hl
  rw [div_le_div_iff₀ (by positivity) hp]
  refine (mul_le_mul_of_nonneg_right hh hp.le).trans ?_
  rw [mul_assoc,← sq]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hl (by decide)) (by norm_num)

theorem subpower_plane_loss {V : ℝ → ℝ} (hV : ∀ r, 0 ≤ V r) {n : ℕ → ℝ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget V (n j)) / (scaleCount (n j) : ℝ))
      atTop (𝓝 0)) :
    Tendsto (fun j => (lastRow (n j) (recordBudget V (n j)) (terminalRatio V (n j)) : ℝ) /
      log (n j)^100) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    ((tendsto_log_atTop.comp hn).const_div_atTop 4422)
    (Eventually.of_forall fun j => div_nonneg (Nat.cast_nonneg _) (even_two.mul_right 50
      |>.pow_nonneg _)) ?_
  have hbudget := recordBudget_subpower hV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  filter_upwards [hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048),
    hn.eventually (eventually_ge_atTop (exp 2)),
    (tendsto_terminalRatio hsmall).eventually_le_const zero_lt_one] with j hB hL hn' hη'
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates (hV _) hn'
  obtain ⟨_,_,hb,hlogB,_⟩ := row_scale_bounds hp hL hlog hB
  have hη := terminalRatio_pos (hV _) hn'
  have hd := terminal_cutoff hp hL hb hlogB hη hη' (terminalRatio_fourth (hV _) hn')
  exact lastRow_loss hp hL hlog hB hd hη'

theorem root_charge {Y R c : ℝ} (hc : 0 < c) (hy : 0 ≤ Y) (hr : 0 ≤ R)
    (h : c ≤ 2*√Y + R) : min (c/2) ((c/4)^2) ≤ Y + R := by
  by_cases hh : c/2 ≤ R
  · exact (min_le_left _ _).trans (hh.trans (le_add_of_nonneg_left hy))
  have hu : c/4 ≤ √Y := by linarith only [h,hh]
  exact (min_le_right _ _).trans (((pow_le_pow_left₀ (by positivity) hu 2).trans_eq
    (sq_sqrt hy)).trans (le_add_of_nonneg_right hr))

end FPP3
