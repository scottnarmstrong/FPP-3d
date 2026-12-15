module

public import FPP3.Prism.RegretLimit
public import FPP3.Prism.ArrayBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The chosen terminal depth satisfies all size conditions
-/

public section

open Real Filter
open scoped Topology
namespace FPP3

variable {E K L η θ : ℝ} {a b : ℕ → ℝ}
variable {V : ℝ → ℝ} {n : ℕ → ℝ}

theorem eventual_regret_depth (hV : ∀ r, 0 ≤ V r) (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget V (n j)) / (scaleCount (n j):ℝ)) atTop (𝓝 0)) (E : ℝ) :
    ∀ᶠ j in atTop, lastRow (n j) (recordBudget V (n j)) (terminalRatio V (n j)) ≤ scaleCount (n j) ∧
      rowSize (n j) (lastRow (n j) (recordBudget V (n j)) (terminalRatio V (n j))) ≤ (recordBudget V (n j))^1100 ∧
      √(4*E)*rowSize (n j) (lastRow (n j) (recordBudget V (n j)) (terminalRatio V (n j))) ≤ (recordBudget V (n j))^1100/4 := by
  have he := (tendsto_terminalRatio hsmall).const_mul (√(4*E))
  have hd := hsmall.const_mul 4422
  rw [mul_zero] at he hd
  filter_upwards [recordBudget_subpower hV hn hsmall 11000 (by norm_num : (0:ℝ) < 1),
    (tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048),
    hn.eventually (eventually_ge_atTop (exp 2)),
    (tendsto_terminalRatio hsmall).eventually_le_const zero_lt_one,
    he.eventually_le_const (by norm_num : (0:ℝ) < 1/4),
    hd.eventually_le_const zero_lt_one] with j hB hL hn' hη' hE hdepth
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates (hV _) hn'
  obtain ⟨_,_,hb,hlogB,hb',_⟩ := row_scale_bounds hp hL hlog hB
  have hη := terminalRatio_pos (hV _) hn'
  have hu := terminal_cutoff hp hL hb hlogB hη hη' (terminalRatio_fourth (hV _) hn')
  have hj := lastRow_bound hp hL hb hu hη'
  rw [← mul_div_assoc,div_le_iff₀ (scaleCount_pos hn'),one_mul] at hdepth
  refine ⟨by exact_mod_cast hj.trans hdepth, rowSize_ceiling hb' hu hη' le_rfl,?_⟩
  have hr := mul_le_mul_of_nonneg_left (lastRow_ratio (n := n j) hb' hu).2 (sqrt_nonneg (4*E))
  have hh := hr.trans hE
  rw [← mul_div_assoc,div_le_iff₀ (pow_pos (zero_lt_one.trans_le hb') 1100)] at hh
  exact hh.trans_eq (by ring)

end FPP3
