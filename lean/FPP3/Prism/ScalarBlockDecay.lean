module

public import FPP3.Prism.HeatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geometric estimates for the age and observation sums
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {p s : ℝ}

theorem power_square_domination (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ≤ 55/56*b) (m : ℕ) :
    ((m:ℝ)+1)^2 * a^m ≤ 16384 * b^m := by
  have hh (n : ℕ) : ((n:ℝ)+128)^2 * a^n ≤ 16384 * b^n := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      have hn : 0 ≤ (n:ℝ) := by positivity
      have he : ((n:ℝ)+1+128)^2 * (55/56) ≤ ((n:ℝ)+128)^2 := by
        nlinarith only [hn,sq_nonneg (n:ℝ)]
      rw [Nat.cast_succ,pow_succ a,pow_succ b,← mul_assoc 16384]
      calc
        _ ≤ ((n:ℝ)+1+128)^2 * (a^n * (55/56*b)) := by gcongr
        _ = (((n:ℝ)+1+128)^2 * (55/56)) * a^n * b := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_right he (by positivity)).trans ih) hb
  refine le_trans ?_ (hh m)
  gcongr
  norm_num

theorem heat_profile_coeff (m h : ℕ) :
    ((m:ℝ)+h+1)^2 * √(exposureVariance m / exposureVariance h) ≤
      268435456 * (8/11:ℝ)^m * (16/11:ℝ)^h := by
  have ha : √(1/2:ℝ) ≤ 55/56*(8/11) := sqrt_le_iff.mpr ⟨by norm_num,by norm_num⟩
  have hb : √(2:ℝ) ≤ 55/56*(16/11) := sqrt_le_iff.mpr ⟨by norm_num,by norm_num⟩
  have hm := power_square_domination (sqrt_nonneg _) (by norm_num) ha m
  have hh := power_square_domination (sqrt_nonneg _) (by norm_num) hb h
  have hc : ((m:ℝ)+h+1)^2 ≤ ((m:ℝ)+1)^2 * ((h:ℝ)+1)^2 := by
    rw [← mul_pow]
    have hx : 0 ≤ (m:ℝ)*h := by positivity
    exact pow_le_pow_left₀ (by positivity) (by linarith only [hx]) _
  have he : exposureVariance m / exposureVariance h = (1/2:ℝ)^m * (2:ℝ)^h := by
    simp [exposureVariance,div_eq_mul_inv]
  have hp (x : ℝ) (hx : 0 ≤ x) (k : ℕ) : √(x^k) = (√x)^k := by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ,pow_succ,sqrt_mul (by positivity),ih]
  rw [he,sqrt_mul (by positivity),hp _ (by norm_num : (0:ℝ) ≤ 1/2),
    hp _ (by norm_num : (0:ℝ) ≤ 2)]
  refine (mul_le_mul_of_nonneg_right hc (by positivity)).trans ?_
  calc
    _ = (((m:ℝ)+1)^2 * √(1/2:ℝ)^m) * (((h:ℝ)+1)^2 * √(2:ℝ)^h) := by ring
    _ ≤ _ := (mul_le_mul hm hh (by positivity) (by positivity)).trans_eq (by ring)

theorem heat_geometry_sum (m : ℕ) :
    (∑ k ∈ Finset.range m, (8/11:ℝ)^k) = 11/3 * (1-(8/11:ℝ)^m) := by
  induction m with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ,ih,pow_succ]; ring

theorem heat_geometry_Ico (l m : ℕ) :
    (∑ k ∈ Finset.Ico l m, (8/11:ℝ)^k) ≤ 4 * (8/11:ℝ)^l := by
  rcases le_total l m with h|h
  · rw [Finset.sum_Ico_eq_sub _ h,heat_geometry_sum,heat_geometry_sum]
    linarith only [show 0 ≤ (8/11:ℝ)^l by positivity,show 0 ≤ (8/11:ℝ)^m by positivity]
  rw [Finset.Ico_eq_empty_of_le h,Finset.sum_empty]
  positivity

end FPP3
