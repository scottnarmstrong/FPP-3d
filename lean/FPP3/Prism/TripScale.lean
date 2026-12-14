module

public import FPP3.Prism.Parameters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The mesh and information scale on the contradiction sequence
-/

@[expose] public section

open Real Filter
open scoped Topology

namespace FPP3

noncomputable def tripMesh (n : ℝ) : ℝ := 1 / log n ^ 100

variable {A : ℝ → ℝ} {n : ℕ → ℝ}

theorem recordBudget_dominates {r : ℝ} (hA : 0 ≤ A r) (hr : exp 2 ≤ r) :
    A r ≤ recordBudget A r ∧ 1 + log (2 + r) ≤ recordBudget A r ∧
    1 / recordBudget A r ^ 100 ≤ tripMesh r ∧ tripMesh r ≤ 1 := by
  have hp := (exp_pos _).trans_le hr
  have hl := (le_log_iff_exp_le hp).mpr hr
  have hl' : 1 ≤ log r := by linarith
  have hx : 2 ≤ r := by linarith [add_one_le_exp (2 : ℝ)]
  have hs : log (2 + r) ≤ 1 + log r := by
    refine (log_le_log (by positivity) (show 2 + r ≤ 2 * r by linarith)).trans ?_
    rw [log_mul (by norm_num) hp.ne']
    linarith [log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)]
  have hB : 2 * log r ≤ recordBudget A r :=
    mul_le_mul_of_nonneg_right (by linarith : 2 ≤ 2 + A r) (by linarith)
  refine ⟨le_trans (by linarith : A r ≤ 2 + A r)
    (le_mul_of_one_le_right (by linarith) hl'), by linarith, ?_, ?_⟩
  · exact one_div_le_one_div_of_le (pow_pos (zero_lt_one.trans_le hl') _)
      (pow_le_pow_left₀ (by linarith) (by linarith) _)
  exact one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hl') |>.trans_eq (one_div_one)

theorem eventually_trip_scale (hA : ∀ r, 0 ≤ A r) (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ))
      atTop (𝓝 0)) (B₀ : ℝ) :
    ∀ᶠ k in atTop, let r := n k
      let B := recordBudget A r
      B₀ ≤ B ∧ 1 + log (2 + r) ≤ B ∧ B ^ 800 ≤ r ∧ A r ≤ B ∧
      1 / B ^ 100 ≤ tripMesh r ∧ tripMesh r ≤ 1 := by
  have hsub := recordBudget_subpower hA hn hsmall 800 (show (0 : ℝ) < 1 by norm_num)
  filter_upwards [((tendsto_recordBudget hA).comp hn).eventually (eventually_ge_atTop B₀),
    hn.eventually (eventually_ge_atTop (exp 2)), hsub] with k hb hr hh
  rw [rpow_one, rpow_ofNat] at hh
  obtain ⟨ha, hl, hm, hu⟩ := recordBudget_dominates (hA _) hr
  exact ⟨hb, hl, hh, ha, hm, hu⟩

theorem information_scale_limit (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ))
      atTop (𝓝 0)) :
    Tendsto (fun k => (12 + 1600 * log (recordBudget A (n k))) / (scaleCount (n k) : ℝ))
      atTop (𝓝 0) := by
  have h := (((tendsto_scaleCount.comp hn).const_div_atTop 12).add (hsmall.const_mul 1600))
  rw [mul_zero, add_zero] at h
  simpa only [add_div, mul_div_assoc, Function.comp_apply] using h

end FPP3
