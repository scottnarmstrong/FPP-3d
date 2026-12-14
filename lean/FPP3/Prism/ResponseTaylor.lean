module

public import FPP3.Prism.Response
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Linearization of the scalar response

The quadratic remainder is uniform in the field value. The sign of
the derivative is needed only for a lower bound on active coordinates.
-/

public section

open Set

namespace FPP3

variable {σ : ℝ → ℝ} {D : ℝ}

theorem scalar_mean (h : Differentiable ℝ σ) (x y : ℝ) :
    ∃ z, |z - x| ≤ |y - x| ∧ σ y - σ x = deriv σ z * (y - x) := by
  rcases lt_trichotomy x y with hxy | hxy | hxy
  · obtain ⟨z,hz,he⟩ := exists_deriv_eq_slope σ hxy
      h.continuous.continuousOn h.differentiableOn
    refine ⟨z, ?_, ((eq_div_iff (sub_ne_zero.mpr hxy.ne')).mp he).symm⟩
    rw [abs_of_pos (sub_pos.mpr hz.1), abs_of_pos (sub_pos.mpr hxy)]
    linarith only [hz.2]
  · exact ⟨x, by simp [hxy], by simp [hxy]⟩
  obtain ⟨z,hz,he⟩ := exists_deriv_eq_slope σ hxy
    h.continuous.continuousOn h.differentiableOn
  refine ⟨z, ?_, ?_⟩
  · rw [abs_of_neg (sub_neg.mpr hz.2), abs_of_neg (sub_neg.mpr hxy)]
    linarith only [hz.1]
  linarith only [(eq_div_iff (sub_ne_zero.mpr hxy.ne')).mp he]

theorem scalar_lipschitz (h : Differentiable ℝ σ) (hd : ∀ t, |deriv σ t| ≤ D) (x y : ℝ) :
    |σ y - σ x| ≤ D * |y - x| := by
  obtain ⟨z, _, he⟩ := scalar_mean h x y
  rw [he, abs_mul]
  exact mul_le_mul_of_nonneg_right (hd z) (abs_nonneg _)

theorem scalar_taylor (h : ContDiff ℝ 2 σ) (hd : ∀ t, |deriv (deriv σ) t| ≤ D) (x v : ℝ) :
    |σ (x + v) - σ x - deriv σ x * v| ≤ D * v ^ 2 := by
  have hd' : ContDiff ℝ 1 (deriv σ) := h.deriv'
  have hD := (abs_nonneg _).trans (hd x)
  obtain ⟨z,hz,he⟩ := scalar_mean (h.differentiable (by decide)) x (x + v)
  rw [add_sub_cancel_left] at hz he
  rw [he, ← sub_mul, abs_mul, ← sq_abs v, sq, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    ((scalar_lipschitz (hd'.differentiable (by decide)) hd x z).trans
      (mul_le_mul_of_nonneg_left hz hD)) (abs_nonneg _)

theorem signed_derivative (h : ContDiff ℝ 2 σ)
    (hd : (∀ t, 0 < deriv σ t) ∨ ∀ t, deriv σ t < 0) {R : ℝ} (hR : 0 ≤ R) :
    ∃ d c : ℝ, |d| = 1 ∧ 0 < c ∧ (∀ t, 0 ≤ d * deriv σ t) ∧
      ∀ t, |t| ≤ R → c ≤ d * deriv σ t := by
  have he : ∃ d : ℝ, |d| = 1 ∧ ∀ t, 0 < d * deriv σ t := by
    rcases hd with hd | hd
    · exact ⟨1, abs_one, fun t => by simpa using hd t⟩
    exact ⟨-1, by norm_num, fun t => by simpa using hd t⟩
  obtain ⟨d,h₁,h₂⟩ := he
  have hc : Continuous (fun t => d * deriv σ t) :=
    continuous_const.mul (h.continuous_deriv (by decide))
  obtain ⟨x,_,hmin⟩ := isCompact_Icc.exists_isMinOn
    (nonempty_Icc.mpr (neg_le_self hR)) hc.continuousOn
  exact ⟨d, d * deriv σ x, h₁, h₂ x, fun t => (h₂ t).le, fun _ ht => hmin (abs_le.mp ht)⟩

end FPP3
