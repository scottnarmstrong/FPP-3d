module

public import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial choices of the auxiliary index and the window width
-/

public section

open Real Filter

namespace FPP3

theorem scale_poly_le (m : ℕ) :
    ∃ r₀ : ℕ, ∀ r : ℕ, r₀ ≤ r → (r : ℝ) ^ m ≤ (2 : ℝ) ^ r := by
  have ht := tendsto_pow_const_div_const_pow_of_one_lt m (show (1 : ℝ) < 2 by norm_num)
  apply eventually_atTop.mp
  filter_upwards [ht.eventually (gt_mem_nhds zero_lt_one)] with r hr
  exact (div_le_one (by positivity)).mp hr.le

theorem scale_exp_le {x : ℝ} {r : ℕ} (hr : 64 ≤ (r : ℝ)) (hx : 4 * x ≤ r) :
    16 * exp x ≤ 2 ^ r := by
  have he : exp (1 / 2) ≤ 2 :=
    (exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans (by norm_num)
  have hh : 16 ≤ exp ((r : ℝ) / 4) :=
    le_trans (by linarith) (add_one_le_exp _)
  calc
    _ ≤ exp ((r : ℝ) / 4) * exp x := mul_le_mul_of_nonneg_right hh (exp_pos x).le
    _ ≤ exp ((r : ℝ) * (1 / 2)) := by rw [← exp_add]; exact exp_le_exp.mpr (by linarith)
    _ ≤ _ := by rw [exp_nat_mul]; exact pow_le_pow_left₀ (exp_pos _).le he r

theorem scale_ceil_power {H : ℝ} (h : 2 ≤ H) (m : ℕ) :
    H ^ m ≤ (⌈H ^ m⌉₊ : ℝ) ∧ (⌈H ^ m⌉₊ : ℝ) ≤ H ^ (m + 1) := by
  have hp : 1 ≤ H ^ m := one_le_pow₀ (by linarith)
  refine ⟨Nat.le_ceil _, (Nat.ceil_lt_add_one (zero_le_one.trans hp)).le.trans ?_⟩
  rw [pow_succ]
  nlinarith only [hp, mul_le_mul_of_nonneg_left h (zero_le_one.trans hp)]

theorem scale_parameter_bounds {H C : ℝ} {D L r : ℕ}
    (hH : 100 ≤ H) (hC : C ≤ H) (hL : (L : ℝ) + 1 ≤ H)
    (hr : H ^ (D + 2) ≤ (r : ℝ)) (hr' : (r : ℝ) ≤ H ^ (D + 2 + 1)) :
    H ≤ r ∧ 4 * H ^ D ≤ r ∧
    100 * (((L * r : ℕ) : ℝ) + 1) ≤ H ^ (D + 5) ∧
    C * (H + ((L * r : ℕ) : ℝ)) ^ 8 ≤ H ^ (8 * (D + 4) + 1) ∧
    C * (H + ((L * r : ℕ) : ℝ)) ≤ H ^ (D + 5) := by
  have h : 1 ≤ H := by linarith
  have h₀ := zero_le_one.trans h
  have hh : H ≤ (r : ℝ) :=
    (le_self_pow₀ h (by omega : D + 2 ≠ 0)).trans hr
  have hd : 4 * H ^ D ≤ r := by
    refine le_trans ?_ hr
    rw [pow_add, mul_comm 4]
    exact mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)
  have ha : H + ((L * r : ℕ) : ℝ) ≤ H ^ (D + 4) := by
    rw [Nat.cast_mul]
    calc
      _ ≤ (r : ℝ) + L * (r : ℝ) := add_le_add hh le_rfl
      _ = ((L : ℝ) + 1) * r := by ring
      _ ≤ H * H ^ (D + 2 + 1) := mul_le_mul hL hr' (by positivity) h₀
      _ = _ := by rw [← pow_succ']
  have hb : C * (H + ((L * r : ℕ) : ℝ)) ≤ H ^ (D + 5) := by
    rw [pow_succ']
    exact mul_le_mul hC ha (by positivity) h₀
  refine ⟨hh, hd, ?_, ?_, hb⟩
  · rw [pow_succ']
    exact mul_le_mul hH ((show ((L * r : ℕ) : ℝ) + 1 ≤ H + ((L * r : ℕ) : ℝ) by
      linarith only [h]).trans ha) (by positivity) h₀
  · rw [pow_succ' H, pow_mul' H]
    exact mul_le_mul hC (pow_le_pow_left₀ (by positivity) ha _) (by positivity) h₀

/-- The window width grows at most polynomially in `H`, and the dyadic
factor `2^r` dominates all required losses. -/
theorem scale_parameters {C : ℝ} (hC : 1 ≤ C) (D L : ℕ) (hL : 1000 ≤ L) :
    ∃ B : ℕ, ∀ᶠ H : ℝ in atTop, ∃ n r W : ℕ, L * r ≤ n ∧ 16 ≤ r ∧
      100 * ((n : ℝ) + 1) ≤ (2 : ℝ) ^ r ∧ H ^ 4 ≤ (W : ℝ) ∧
      C * (H + n) ^ 8 ≤ (W : ℝ) ∧ (W : ℝ) ≤ H ^ B ∧
      C * (H + n) * (W : ℝ) ^ 2 ≤ (2 : ℝ) ^ r ∧ 16 * exp (H ^ D) ≤ (2 : ℝ) ^ r := by
  let B := 8 * (D + 4) + 1 + 1
  let m := D + 5 + B * 2
  obtain ⟨r₀, hr₀⟩ := scale_poly_le m
  refine ⟨B, ?_⟩
  filter_upwards [eventually_ge_atTop C,
    eventually_ge_atTop ((L : ℝ) + 1), eventually_ge_atTop (r₀ : ℝ)] with H hc hl h₀
  have hH : 100 ≤ H := by linarith [show (1000 : ℝ) ≤ L by exact_mod_cast hL]
  have h : 1 ≤ H := hC.trans hc
  have hp := zero_le_one.trans h
  let r := ⌈H ^ (D + 2)⌉₊
  let W := ⌈H ^ (8 * (D + 4) + 1)⌉₊
  have hr := scale_ceil_power (H := H) (by linarith) (D + 2)
  obtain ⟨hh, hd, hn, hw, hw'⟩ := scale_parameter_bounds hH hc hl hr.1 hr.2
  have hW := scale_ceil_power (H := H) (by linarith) (8 * (D + 4) + 1)
  have hq : H ^ m ≤ (2 : ℝ) ^ r :=
    (pow_le_pow_left₀ hp hh m).trans (hr₀ r (Nat.cast_le.mp (h₀.trans hh)))
  have ht : (64 : ℝ) ≤ r := (show (64 : ℝ) ≤ 100 by norm_num).trans (hH.trans hh)
  have h₂ : (16 : ℝ) ≤ r := (show (16 : ℝ) ≤ 64 by norm_num).trans ht
  refine ⟨L * r, r, W, le_rfl, by exact_mod_cast h₂, ?_, ?_, hw.trans hW.1, hW.2,
    ?_, scale_exp_le ht hd⟩
  · exact hn.trans ((pow_le_pow_right₀ h (Nat.le_add_right (D + 5) _)).trans hq)
  · exact (pow_le_pow_right₀ h (by omega : 4 ≤ 8 * (D + 4) + 1)).trans hW.1
  · refine le_trans ?_ hq
    unfold m
    rw [pow_add, pow_mul]
    exact mul_le_mul hw' (pow_le_pow_left₀ (Nat.cast_nonneg W) hW.2 2) (sq_nonneg _) (by positivity)

end FPP3
