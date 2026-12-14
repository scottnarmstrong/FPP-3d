module

public import FPP3.Prism.Reference
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Quantitative consequences of the fresh exponential identity

A one-sided Taylor bound for all real arguments gives the lower bound on
the fresh mean. We control its remainder by the fresh square exponential
moment, with no truncation of the normalized strip change.
-/

public section

open MeasureTheory Filter Real

namespace FPP3

theorem exp_lower_cubic (x : ℝ) :
    1 + x + x ^ 2 / 2 - |x| ^ 3 ≤ exp x := by
  rcases le_total |x| 1 with h | h
  · have H := (abs_le.mp (Real.exp_bound h (by decide : 0 < 3))).1
    norm_num [Finset.sum_range_succ, Nat.factorial] at H
    linarith [pow_nonneg (abs_nonneg x) 3]
  · have H := pow_le_pow_right₀ h (by decide : 2 ≤ 3)
    rw [sq_abs] at H
    linarith [sq_nonneg x, add_one_le_exp x]

theorem abs_pow_le_exp_sq {a : ℝ} (ha : 0 < a) (x : ℝ) (j : ℕ) :
    |x| ^ j ≤ (1 + (j.factorial : ℝ) / a ^ j) * exp (a * x ^ 2) := by
  have he := one_le_exp (show 0 ≤ a * x ^ 2 by positivity)
  have hc : 0 ≤ (j.factorial : ℝ) / a ^ j := by positivity
  rcases le_total |x| 1 with h | h
  · exact (pow_le_one₀ (abs_nonneg x) h).trans (one_le_mul_of_one_le_of_one_le
      (le_add_of_nonneg_right hc) he)
  · have hx : |x| ≤ x ^ 2 := by nlinarith [sq_abs x]
    have H := Real.pow_div_factorial_le_exp _ (show 0 ≤ a * x ^ 2 by positivity) j
    rw [mul_pow, div_le_iff₀ (by positivity : 0 < (j.factorial : ℝ))] at H
    calc
      _ ≤ (x ^ 2) ^ j := pow_le_pow_left₀ (abs_nonneg _) hx _
      _ ≤ (j.factorial : ℝ) / a ^ j * exp (a * x ^ 2) := by
        rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
        linarith
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_left zero_le_one) (exp_nonneg _)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {a d : ℝ} {M : Ω → ℝ}

theorem abs_moment_of_exp_sq (ha : 0 < a) (hm : AEMeasurable M P)
    (he : Integrable (fun ω => exp (a * M ω ^ 2)) P) (j : ℕ) :
    Integrable (fun ω => |M ω| ^ j) P ∧
      (∫ ω, |M ω| ^ j ∂P) ≤ (1 + (j.factorial : ℝ) / a ^ j) * ∫ ω, exp (a * M ω ^ 2) ∂P := by
  have hi := he.const_mul (1 + (j.factorial : ℝ) / a ^ j)
  have h : Integrable (fun ω => |M ω| ^ j) P := by
    refine hi.mono' (by fun_prop) (Eventually.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity : 0 ≤ |M ω| ^ j)]
    exact abs_pow_le_exp_sq ha _ _
  refine ⟨h, ?_⟩
  rw [← integral_const_mul]
  exact integral_mono h hi (fun _ => abs_pow_le_exp_sq ha _ _)

theorem memLp_two_of_exp_sq (ha : 0 < a) (hm : AEMeasurable M P)
    (he : Integrable (fun ω => exp (a * M ω ^ 2)) P) : MemLp M 2 P := by
  rw [memLp_two_iff_integrable_sq hm.aestronglyMeasurable]
  simpa only [sq_abs] using (abs_moment_of_exp_sq ha hm he 2).1

theorem reference_mean_lower [IsProbabilityMeasure P] (hd : 0 < d)
    (hM : MemLp M 2 P) (h₃ : Integrable (fun ω => |M ω| ^ 3) P)
    (hexp : (∫ ω, exp (-d * M ω) ∂P) = 1) :
    d / 2 * (∫ ω, M ω ^ 2 ∂P) - d ^ 2 * (∫ ω, |M ω| ^ 3 ∂P) ≤ ∫ ω, M ω ∂P := by
  have he : Integrable (fun ω => exp (-d * M ω)) P := by
    by_contra hn
    exact (hexp.trans_ne one_ne_zero) (integral_undef hn)
  have hi : Integrable (fun ω => 1 + -d * M ω) P :=
    (integrable_const 1).add ((hM.integrable (by norm_num)).const_mul _)
  have hj : Integrable (fun ω => 1 + -d * M ω + (d ^ 2 / 2) * M ω ^ 2) P :=
    hi.add (hM.integrable_sq.const_mul _)
  have hk : Integrable (fun ω => 1 + -d * M ω + (d ^ 2 / 2) * M ω ^ 2 -
      d ^ 3 * |M ω| ^ 3) P := hj.sub (h₃.const_mul _)
  have hbound := integral_mono hk he (fun ω => by
    have h := exp_lower_cubic (-d * M ω)
    rw [abs_mul, abs_neg, abs_of_pos hd] at h
    linarith only [h])
  rw [integral_sub hj (h₃.const_mul _), integral_add hi (hM.integrable_sq.const_mul _),
    integral_add (integrable_const _) ((hM.integrable (by norm_num)).const_mul _),
    integral_const, probReal_univ, one_smul, integral_const_mul, integral_const_mul,
    integral_const_mul, hexp] at hbound
  apply le_of_mul_le_mul_left _ hd
  linarith

end FPP3
