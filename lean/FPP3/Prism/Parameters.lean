module

public import FPP3.Prism.Sequence
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Consequences of the subpower budget

All the fixed powers of B used to enlarge the path class have negligible
logarithm. The fourth root of L/K absorbs both terminal errors in Prism.
-/

@[expose] public section

open Filter Real
open scoped Topology

namespace FPP3

variable {A : ℝ → ℝ} {n : ℕ → ℝ}

theorem scaleCount_pos {r : ℝ} (hr : exp 2 ≤ r) : 0 < (scaleCount r : ℝ) := by
  have h := (le_log_iff_exp_le ((exp_pos _).trans_le hr)).2 hr
  linarith [log_le_two_mul_scaleCount hr]

theorem tendsto_recordBudget (hA : ∀ r, 0 ≤ A r) :
    Tendsto (recordBudget A) atTop atTop := by
  apply tendsto_atTop_mono' atTop _ tendsto_log_atTop
  filter_upwards [eventually_ge_atTop (1 : ℝ)] with r hr
  exact le_mul_of_one_le_left (log_nonneg hr) (by linarith [hA r])

theorem recordBudget_subpower (hA : ∀ r, 0 ≤ A r) (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ))
      atTop (𝓝 0)) (C : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ k in atTop, recordBudget A (n k) ^ C ≤ n k ^ ε := by
  have hu := hsmall.const_mul C
  rw [mul_zero] at hu
  filter_upwards [hn.eventually (eventually_ge_atTop (exp 2)),
    hu.eventually_lt_const (mul_pos hε (log_pos (by norm_num : (1 : ℝ) < 2)))] with k hnk h
  have hB := (show (0 : ℝ) < 4 by norm_num).trans_le (recordBudget_lower (hA _) hnk)
  rw [le_rpow_iff_log_le (rpow_pos_of_pos hB _) ((exp_pos _).trans_le hnk), log_rpow hB]
  rw [← mul_div_assoc, div_lt_iff₀ (scaleCount_pos hnk)] at h
  have hl := scaleCount_mul_log_two_le ((one_le_exp (by norm_num : (0 : ℝ) ≤ 2)).trans hnk)
  exact h.le.trans (by rw [mul_assoc, mul_comm (log 2)]; exact mul_le_mul_of_nonneg_left hl hε.le)

/-- Threshold for the last row of the dyadic array. -/
noncomputable def terminalRatio (A : ℝ → ℝ) (r : ℝ) : ℝ :=
  (log (recordBudget A r) / (scaleCount r : ℝ)) ^ ((1 : ℝ) / 4)

theorem terminalRatio_pos {r : ℝ} (hA : 0 ≤ A r) (hr : exp 2 ≤ r) :
    0 < terminalRatio A r :=
  rpow_pos_of_pos (div_pos (log_pos ((by norm_num : (1 : ℝ) < 4).trans_le
    (recordBudget_lower hA hr))) (scaleCount_pos hr)) _

theorem tendsto_terminalRatio
    (hsmall : Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ))
      atTop (𝓝 0)) :
    Tendsto (fun k => terminalRatio A (n k)) atTop (𝓝 0) := by
  have h := hsmall.rpow_const (Or.inr (by norm_num : (0 : ℝ) ≤ 1 / 4))
  rwa [zero_rpow (by norm_num : (1 : ℝ) / 4 ≠ 0)] at h

theorem terminalRatio_sq {r : ℝ} (hA : 0 ≤ A r) (hr : exp 2 ≤ r) :
    terminalRatio A r ^ 2 = √(log (recordBudget A r) / (scaleCount r : ℝ)) := by
  have h := div_nonneg (log_nonneg ((by norm_num : (1 : ℝ) ≤ 4).trans
    (recordBudget_lower hA hr))) (Nat.cast_nonneg (scaleCount r) (α := ℝ))
  rw [terminalRatio, ← Real.rpow_mul_natCast h, Real.sqrt_eq_rpow]
  norm_num

theorem terminalRatio_fourth {r : ℝ} (hA : 0 ≤ A r) (hr : exp 2 ≤ r) :
    terminalRatio A r ^ 4 = log (recordBudget A r) / (scaleCount r : ℝ) := by
  rw [show (4 : ℕ) = 2 * 2 by decide, pow_mul, terminalRatio_sq hA hr, Real.sq_sqrt]
  exact div_nonneg (log_nonneg ((by norm_num : (1 : ℝ) ≤ 4).trans
    (recordBudget_lower hA hr))) (Nat.cast_nonneg _)

/-- The scale of the terminal error in the proof of the two end rows.
The exponent 50 can be replaced by any positive integer. -/
theorem tendsto_terminal_error (hA : ∀ r, 0 ≤ A r) (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ))
      atTop (𝓝 0)) {p : ℕ} (hp : 1 ≤ p) :
    Tendsto (fun k => (1 / (scaleCount (n k) : ℝ) ^ p +
      √(log (recordBudget A (n k)) / (scaleCount (n k) : ℝ))) / terminalRatio A (n k)
      + terminalRatio A (n k)) atTop (𝓝 0) := by
  have hd := tendsto_terminalRatio hsmall
  have hl := tendsto_log_atTop.comp ((tendsto_recordBudget hA).comp hn)
  have he : Tendsto (fun k => terminalRatio A (n k) ^ 3 / log (recordBudget A (n k)))
      atTop (𝓝 0) := (hd.pow 3).div_atTop hl
  have hx : Tendsto (fun k => 1 / (scaleCount (n k) : ℝ) ^ p / terminalRatio A (n k))
      atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
      tendsto_const_nhds he ?_ ?_
    · filter_upwards [hn.eventually (eventually_ge_atTop (exp 2))] with k hk
      exact div_nonneg (by positivity) (terminalRatio_pos (hA _) hk).le
    · filter_upwards [hn.eventually (eventually_ge_atTop (exp 2)),
        (tendsto_scaleCount.comp hn).eventually (eventually_ge_atTop (1 : ℝ))]
        with k hk hK
      have hδ := terminalRatio_pos (hA _) hk
      have hL := log_pos ((by norm_num : (1 : ℝ) < 4).trans_le (recordBudget_lower (hA _) hk))
      have hKp : 0 < (scaleCount (n k) : ℝ) := scaleCount_pos hk
      calc
        _ ≤ 1 / (scaleCount (n k) : ℝ) / terminalRatio A (n k) :=
          div_le_div_of_nonneg_right (one_div_le_one_div_of_le hKp
            (by simpa only [Function.comp_apply, pow_one] using pow_le_pow_right₀ hK hp)) hδ.le
        _ = _ := by
          rw [eq_div_iff hL.ne', div_mul_eq_mul_div, one_div, inv_mul_eq_div,
            ← terminalRatio_fourth (hA _) hk, pow_succ, mul_div_cancel_right₀ _ hδ.ne']
  have hu := (hx.add hd).add hd
  rw [add_zero, add_zero] at hu
  refine hu.congr' ?_
  filter_upwards [hn.eventually (eventually_ge_atTop (exp 2))] with k hk
  rw [add_div, ← terminalRatio_sq (hA _) hk, sq, mul_div_cancel_right₀ _
    (terminalRatio_pos (hA _) hk).ne']

end FPP3
