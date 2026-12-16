module

public import FPP3.Tariff.Prices
public import FPP3.Tariff.Lengths
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From integer cost tests to Cauchy–Schwarz

We divide each coefficient by its own length fraction before rounding up.
In particular the two costs on the right are added before the square is taken.
-/

public section

namespace FPP3

private theorem tariff_fold_sum {m : ℕ} (f : Fin m → ℕ) :
    Fin.foldr m (fun i s => f i + s) 0 = ∑ i, f i := by
  induction m with
  | zero => simp [Fin.foldr_zero]
  | succ m ih => rw [Fin.foldr_succ, Fin.sum_univ_succ, ih]

private theorem tariff_weight_num (i : Fin 8) :
    (tariffWeightNum i : ℝ) = 180180 * tariffWeight i := by
  fin_cases i <;> norm_num [tariffWeightNum, tariffWeight]

private theorem tariff_weighted_sum (f : Fin 8 → ℕ) :
    ∑ i, tariffWeight i * tariffFraction (f i) =
      (tariffWeighted f : ℝ) / (180180 * tariffGrid) := by
  unfold tariffWeighted tariffFraction
  rw [tariff_fold_sum (fun i => tariffWeightNum i * f i), Nat.cast_sum, Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Nat.cast_mul, tariff_weight_num]
  have hG := tariff_grid_pos
  field_simp

private theorem tariff_round_up (x : ℕ) {y : ℕ} (hy : 0 < y) :
    (x : ℝ) / y ≤ ((x / y + 1 : ℕ) : ℝ) := by
  apply (div_le_iff₀ (show 0 < (y : ℝ) by exact_mod_cast hy)).mpr
  rw [mul_comm]
  exact_mod_cast (Nat.lt_mul_div_succ x hy).le

variable {n : ℕ} {D : ℝ} {w : TariffRow n} {ρ : Fin n → ℕ}

private theorem tariff_left_cost (hD : 0 ≤ D) (ha : 0 < w.a) (ρ : Fin n → ℕ) :
    (∑ i, tariffWeight i * (D * tariffFraction w.early *
        tariffFraction (tariffBlend ρ (w.left i)))) / tariffFraction w.a ≤ D * w.leftCost ρ := by
  let f := fun i => tariffBlend ρ (w.left i)
  have hG := tariff_grid_pos
  have ha' : 0 < (w.a : ℝ) := by exact_mod_cast ha
  have h := tariff_round_up (w.early * tariffWeighted f)
    (show 0 < 180180 * w.a * tariffGrid from
      Nat.mul_pos (Nat.mul_pos (by decide) ha) (by decide))
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h hD)
  simp_rw [mul_left_comm (tariffWeight _) (D * tariffFraction w.early)]
  rw [← Finset.mul_sum, tariff_weighted_sum f]
  unfold tariffFraction
  push_cast
  field_simp

private theorem tariff_middle_cost (hD : 0 ≤ D) (hj : 0 < w.j) (hT : 0 < w.T)
    (ρ : Fin n → ℕ) :
    D * tariffFraction w.early * ρ w.g / tariffFraction w.j / tariffFraction w.T ≤
      D * w.middleCost ρ := by
  have h := tariff_round_up (w.early * tariffGrid * ρ w.g) (Nat.mul_pos hj hT)
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h hD)
  have hG := tariff_grid_pos
  have hj' : 0 < (w.j : ℝ) := by exact_mod_cast hj
  have hT' : 0 < (w.T : ℝ) := by exact_mod_cast hT
  unfold tariffFraction
  push_cast
  field_simp

private theorem tariff_right_cost (hD : 0 ≤ D) (hr : 0 < w.r) (ρ : Fin n → ℕ) :
    (D * tariffFraction w.late * ρ w.u +
      tariffFraction w.q * (D * tariffFraction (tariffBlend ρ w.right))) / tariffFraction w.r ≤
        D * w.rightCost ρ := by
  have h := tariff_round_up (w.late * tariffGrid * ρ w.u + w.q * tariffBlend ρ w.right)
    (Nat.mul_pos hr (by decide : 0 < tariffGrid))
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h hD)
  have hG := tariff_grid_pos
  have hr' : 0 < (w.r : ℝ) := by exact_mod_cast hr
  unfold tariffFraction
  push_cast
  field_simp

private theorem tariff_scaled_square {x : ℝ} {a : ℕ} (hD : 0 ≤ D) (hx : 0 ≤ x)
    (h : x ≤ D * a) : x^2 ≤ D^2 * (a : ℝ)^2 := by
  rw [← mul_pow]
  exact (sq_le_sq₀ hx (by positivity)).mpr h

private theorem tariff_square_test {A J R P q : ℕ}
    (h : (A^2 + J^2 + R^2) * tariffGrid^2 ≤ ((tariffGrid + q) * P)^2) :
    (A : ℝ)^2 + (J : ℝ)^2 + (R : ℝ)^2 ≤ ((1 + tariffFraction q) * P)^2 := by
  have hG := tariff_grid_pos
  unfold tariffFraction
  field_simp
  rw [mul_pow] at h
  exact_mod_cast h

theorem TariffRow.three_norm {i : Fin n} (hD : 0 ≤ D)
    (ha : 0 < w.a) (hj : 0 < w.j) (hr : 0 < w.r) (hT : 0 < w.T)
    (h : ((w.leftCost ρ)^2 + (w.middleCost ρ)^2 + (w.rightCost ρ)^2) * tariffGrid^2 ≤
      ((tariffGrid + w.q) * ρ i)^2) :
    ((∑ t, tariffWeight t * (D * tariffFraction w.early *
      tariffFraction (tariffBlend ρ (w.left t)))) / tariffFraction w.a)^2 +
    (D * tariffFraction w.early * ρ w.g / tariffFraction w.j / tariffFraction w.T)^2 +
    ((D * tariffFraction w.late * ρ w.u +
      tariffFraction w.q * (D * tariffFraction (tariffBlend ρ w.right))) / tariffFraction w.r)^2 ≤
    ((1 + tariffFraction w.q) * (D * ρ i))^2 := by
  have hA := tariff_scaled_square hD
    (div_nonneg (Finset.sum_nonneg fun t _ => mul_nonneg (tariffWeight_pos t).le
      (mul_nonneg (mul_nonneg hD (tariffFraction_nonneg _)) (tariffFraction_nonneg _)))
      (tariffFraction_nonneg _)) (tariff_left_cost hD ha ρ)
  have hJ := tariff_scaled_square hD (div_nonneg (div_nonneg
    (mul_nonneg (mul_nonneg hD (tariffFraction_nonneg _)) (Nat.cast_nonneg _))
    (tariffFraction_nonneg _)) (tariffFraction_nonneg _)) (tariff_middle_cost hD hj hT ρ)
  have hR := tariff_scaled_square hD (div_nonneg (add_nonneg
    (mul_nonneg (mul_nonneg hD (tariffFraction_nonneg _)) (Nat.cast_nonneg _))
    (mul_nonneg (tariffFraction_nonneg _) (mul_nonneg hD (tariffFraction_nonneg _))))
    (tariffFraction_nonneg _)) (tariff_right_cost hD hr ρ)
  refine (add_le_add (add_le_add hA hJ) hR).trans ?_
  rw [← mul_add, ← mul_add, mul_left_comm (1 + tariffFraction w.q) D, mul_pow D]
  exact mul_le_mul_of_nonneg_left (tariff_square_test h) (sq_nonneg _)

theorem tariff_divide_cost {x y : ℕ} (hD : 0 ≤ D)
    (h : 8 * (tariffShrink * x)^2 ≤ (tariffGrid * y)^2)
    (u v w : ℝ) (_ : 0 ≤ u) (_ : 0 ≤ v) (hw : 0 ≤ w) (hs : u^2 + v^2 = w^2) :
    D * tariffFraction tariffShrink * x * u / (1 / 2) +
      D * tariffFraction tariffShrink * x * v / (1 / 2) ≤ D * y * w := by
  have hn : 8 * (tariffFraction tariffShrink * x)^2 ≤ (y : ℝ)^2 := by
    have hG := tariff_grid_pos
    unfold tariffFraction
    field_simp
    rw [mul_pow, mul_pow, ← mul_assoc] at h
    exact_mod_cast h
  have hh : (D * tariffFraction tariffShrink * x / (1 / 2))^2 + (0 : ℝ)^2 +
      (D * tariffFraction tariffShrink * x / (1 / 2))^2 ≤ (D * y)^2 := by
    convert mul_le_mul_of_nonneg_left hn (sq_nonneg D) using 1 <;> ring
  have hsum : u^2 + (0 : ℝ)^2 + v^2 = w^2 := by simpa using hs
  simpa only [zero_mul, add_zero, div_mul_eq_mul_div] using
    tariff_cauchy (by positivity) hh hw hsum

end FPP3
