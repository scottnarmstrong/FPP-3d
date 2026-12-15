module

public import FPP3.Prism.HeatBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovering the ratio of block mass to smoothing variance
-/

public section

open Real Finset Set
open scoped BigOperators

namespace FPP3

variable {n X Y Z D M L P R S E η θ ξ : ℝ} {m d j k J : ℕ}

theorem heatBudget_poly (m d : ℕ) :
    ((m:ℝ)+1)^2 ≤ ((m:ℝ)+d+1)^2 ∧ (d:ℝ) ≤ ((m:ℝ)+d+1)^2 := by
  refine ⟨pow_le_pow_left₀ (by positivity) (by linarith only [Nat.cast_nonneg (α := ℝ) d]) 2,?_⟩
  have hh : 1 ≤ ((m:ℝ)+d+1) := by simp; positivity
  exact le_trans (by linarith only [Nat.cast_nonneg (α := ℝ) m])
    (le_self_pow₀ hh (by decide : 2 ≠ 0))

theorem heatRatio_mono (m : ℕ) {l d : ℕ} (h : l ≤ d) :
    √(exposureVariance m / exposureVariance l) ≤ √(exposureVariance m / exposureVariance d) :=
  sqrt_le_sqrt (div_le_div_of_nonneg_left (exposureVariance_bounds m).1.le
    (exposureVariance_bounds d).1 (exposureVariance_antitone h))

theorem heatBudget_slope (hP : 0 ≤ P) (hη : 0 < η) (hθ : 0 < θ) {l : ℕ} (hl : l ≤ d)
    (hx : √(exposureVariance m * exposureVariance l) * X ≤ (P*(slopeBudget η θ*((m:ℝ)+1)^2))) :
    exposureVariance m * X ≤ P*slopeBudget η θ*(((m:ℝ)+d+1)^2 * √(exposureVariance m / exposureVariance d)) := by
  have hs := slopeBudget_nonneg hη hθ
  have he := mul_le_mul_of_nonneg_left hx (sqrt_nonneg (exposureVariance m / exposureVariance l))
  rw [← mul_assoc,heatRatio_mul] at he
  refine he.trans ?_
  have h := mul_le_mul (heatBudget_poly m d).1 (heatRatio_mono m hl)
    (sqrt_nonneg _) (sq_nonneg _)
  exact (le_of_eq (by ring)).trans (mul_le_mul_of_nonneg_left h (mul_nonneg hP hs))

theorem heatBudget_bound (hP : 0 ≤ P) (hE : 0 ≤ E) (hη : 0 < η) (hθ : 0 < θ) (hξ : 0 < ξ)
    (hh : M ≤ 6 * exposureVariance m * (X + Y + Z + R) + 2 * exposureVariance m * (D / ξ))
    (hx : √(exposureVariance m * exposureVariance d) * X ≤ (P*(slopeBudget η θ*((m:ℝ)+1)^2)))
    (hy : √(exposureVariance m * exposureVariance d) * Y ≤ (P*(slopeBudget η θ*((m:ℝ)+1)^2)))
    (hz : √(exposureVariance m * exposureVariance 0) * Z ≤ (P*(slopeBudget η θ*((m:ℝ)+1)^2)))
    (hr : R ≤ P * ((d:ℝ) * (320 * E)))
    (hi : D ≤ P * (44800000 * ((m:ℝ)+d+1)^2)) :
    M ≤ P * (heatBudget E η θ ξ) * (((m:ℝ)+d+1)^2 * √(exposureVariance m / exposureVariance d)) := by
  have hx' := heatBudget_slope hP hη hθ (le_refl d) hx
  have hy' := heatBudget_slope hP hη hθ (le_refl d) hy
  have hz' := heatBudget_slope hP hη hθ (Nat.zero_le d) hz
  have hm := (exposureVariance_bounds m).1.le
  have hr' : exposureVariance m * R ≤ P*(320*E)*(((m:ℝ)+d+1)^2 * √(exposureVariance m / exposureVariance d)) := by
    refine (mul_le_mul_of_nonneg_left hr hm).trans ?_
    have h := mul_le_mul (heatBudget_poly m d).2 (heatRatio_le m d) hm (sq_nonneg _)
    exact (le_of_eq (by ring)).trans (mul_le_mul_of_nonneg_left h (by positivity))
  have hi' : exposureVariance m * (D/ξ) ≤ P*(44800000/ξ)*(((m:ℝ)+d+1)^2 * √(exposureVariance m / exposureVariance d)) := by
    refine (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right hi hξ.le) hm).trans ?_
    have h := mul_le_mul_of_nonneg_left (heatRatio_le m d) (sq_nonneg ((m:ℝ)+d+1))
    exact (le_of_eq (by ring)).trans (mul_le_mul_of_nonneg_left h (by positivity))
  unfold heatBudget
  have h := add_le_add (mul_le_mul_of_nonneg_left (add_le_add (add_le_add (add_le_add hx' hy') hz') hr')
    (show (0:ℝ) ≤ 6 by norm_num)) (mul_le_mul_of_nonneg_left hi' (show (0:ℝ) ≤ 2 by norm_num))
  refine hh.trans ((le_of_eq ?_).trans (h.trans_eq ?_)) <;> ring

end FPP3
