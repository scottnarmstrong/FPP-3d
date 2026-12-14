module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A bounded test and the Gaussian correction

The bound on the correction at the bottom of the array and the sign of
its midpoint defect prevent a loss proportional to the number of rows.
-/

@[expose] public section

open Real Set

namespace FPP3

noncomputable def cosineTest (T x : ℝ) : ℝ := 2 * T ^ 2 * (1 - cos (x / T))

noncomputable def gaussianCorrection (T v : ℝ) : ℝ :=
  v - 2 * T ^ 2 * (1 - exp (-v / (2 * T ^ 2)))

theorem cosineTest_nonneg (T x : ℝ) : 0 ≤ cosineTest T x :=
  mul_nonneg (by positivity) (sub_nonneg.2 (cos_le_one _))

theorem cosineTest_le (T x : ℝ) : cosineTest T x ≤ 4 * T ^ 2 := by
  calc
    _ ≤ 2 * T ^ 2 * 2 := mul_le_mul_of_nonneg_left
      (by linarith [(abs_le.mp (abs_cos_le_one (x / T))).1]) (by positivity)
    _ = _ := by ring

theorem one_sub_cos_le_half_sq (x : ℝ) : 1 - cos x ≤ x ^ 2 / 2 := by
  have hs : sin (x / 2) ^ 2 ≤ (x / 2) ^ 2 := sq_le_sq.2 abs_sin_le_abs
  have hc : cos x = 2 * cos (x / 2) ^ 2 - 1 := by
    conv_lhs => rw [show x = 2 * (x / 2) by ring, cos_two_mul]
  nlinarith [sin_sq_add_cos_sq (x / 2)]

theorem cosineTest_le_sq (T x : ℝ) : cosineTest T x ≤ x ^ 2 := by
  by_cases h : T = 0
  · simp [cosineTest, h, sq_nonneg]
  calc
    _ ≤ 2 * T ^ 2 * ((x / T) ^ 2 / 2) :=
      mul_le_mul_of_nonneg_left (one_sub_cos_le_half_sq _) (by positivity)
    _ = _ := by field_simp

theorem cosineTest_lipschitz {T : ℝ} (hT : 0 < T) (x y : ℝ) :
    |cosineTest T x - cosineTest T y| ≤ 2 * T * |x - y| := by
  rw [cosineTest, cosineTest, ← mul_sub, sub_sub_sub_cancel_left, abs_mul,
    abs_of_nonneg (by positivity : 0 ≤ 2 * T ^ 2)]
  calc
    _ ≤ 2 * T ^ 2 * |y / T - x / T| :=
      mul_le_mul_of_nonneg_left (abs_cos_sub_cos_le _ _) (by positivity)
    _ = _ := by
      rw [← sub_div, abs_div, abs_of_pos hT, abs_sub_comm y x]
      field_simp

theorem gaussianCorrection_nonneg {T : ℝ} (hT : 0 < T) (v : ℝ) :
    0 ≤ gaussianCorrection T v := by
  have ha : 0 < 2 * T ^ 2 := by positivity
  have h := mul_le_mul_of_nonneg_left (add_one_le_exp (-v / (2 * T ^ 2))) ha.le
  rw [mul_add, mul_div_cancel₀ _ ha.ne'] at h
  unfold gaussianCorrection
  linarith

theorem gaussianCorrection_le {T v : ℝ} (hT : 0 < T) (hv : 0 ≤ v) :
    gaussianCorrection T v ≤ v ^ 2 / (2 * T ^ 2) := by
  have ha : 0 < 2 * T ^ 2 := by positivity
  have hr (x : ℝ) (hx : 0 ≤ x) : exp (-x) ≤ 1 - x + x ^ 2 := by
    rw [exp_neg]
    calc
      _ ≤ (x + 1)⁻¹ := inv_anti₀ (by positivity) (add_one_le_exp x)
      _ ≤ _ := by
        rw [inv_le_iff_one_le_mul₀ (by positivity : 0 < x + 1)]
        nlinarith [pow_nonneg hx 3]
  have h := mul_le_mul_of_nonneg_left (hr (v / (2 * T ^ 2)) (div_nonneg hv ha.le)) ha.le
  rw [← neg_div] at h
  unfold gaussianCorrection
  calc
    _ ≤ v - (2 * T ^ 2) * (1 - (1 - v / (2 * T ^ 2) + (v / (2 * T ^ 2)) ^ 2)) := by
      linarith
    _ = _ := by field_simp; ring

theorem gaussianCorrection_convex {T : ℝ} (hT : 0 < T) :
    ConvexOn ℝ univ (gaussianCorrection T) := by
  refine ⟨convex_univ, ?_⟩
  intro v _ w _ a b ha hb hab
  have hc := convexOn_exp.2 (mem_univ (-v / (2 * T ^ 2))) (mem_univ (-w / (2 * T ^ 2)))
    ha hb hab
  simp only [smul_eq_mul] at hc ⊢
  rw [show a * (-v / (2 * T ^ 2)) + b * (-w / (2 * T ^ 2)) =
    -(a * v + b * w) / (2 * T ^ 2) by ring] at hc
  have h := mul_le_mul_of_nonneg_left hc (by positivity : 0 ≤ 2 * T ^ 2)
  unfold gaussianCorrection
  linarith [congrArg (fun z => 2 * T ^ 2 * z) hab]

theorem gaussianCorrection_midpoint {T : ℝ} (hT : 0 < T) (v w : ℝ) :
    gaussianCorrection T ((v + w) / 2) ≤ (gaussianCorrection T v + gaussianCorrection T w) / 2 := by
  have h := (gaussianCorrection_convex hT).2 (mem_univ v) (mem_univ w)
    (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  simp only [smul_eq_mul] at h
  rw [show 1 / 2 * v + 1 / 2 * w = (v + w) / 2 by ring] at h
  linarith

end FPP3
