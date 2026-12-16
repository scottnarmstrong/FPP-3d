module

public import FPP3.Portal.Setup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Scale comparisons in a guarded block
-/

public section

open Real Set Metric

namespace FPP3

variable {W : ℚ} {H ε ζ Λ θ : ℝ}

theorem PortalScale.H_pos (h : PortalScale W H ε ζ Λ θ) : 0 < H :=
  lt_of_lt_of_le (by norm_num) h.height

theorem PortalScale.large (h : PortalScale W H ε ζ Λ θ) : 1000000 * H ≤ (W : ℝ) := by
  have hh := pow_le_pow_left₀ (by norm_num) h.height 3
  apply le_trans _ h.width
  rw [show (4 : ℕ) = 3 + 1 from rfl, pow_succ]
  exact mul_le_mul_of_nonneg_right (by norm_num at hh; linarith only [hh]) h.H_pos.le

theorem PortalScale.W_ge (h : PortalScale W H ε ζ Λ θ) : 1000000 ≤ (W : ℝ) := by
  linarith only [h.large, h.height]

theorem PortalScale.W_pos (h : PortalScale W H ε ζ Λ θ) : 0 < (W : ℝ) :=
  lt_of_lt_of_le (by norm_num) h.W_ge

theorem PortalScale.W_sq (h : PortalScale W H ε ζ Λ θ) : (W : ℝ) ≤ (W : ℝ)^2 :=
  le_self_pow₀ (by linarith only [h.W_ge]) (by decide)

theorem PortalScale.W_rat (h : PortalScale W H ε ζ Λ θ) : 1000000 ≤ W := by
  exact_mod_cast h.W_ge

theorem PortalScale.eps_bound (h : PortalScale W H ε ζ Λ θ) :
    10^15 * (Λ * H) ≤ ε * H := by
  have he := mul_le_mul_of_nonneg_right h.radius_le h.H_pos.le
  linarith only [he]

theorem PortalScale.slack_bound (h : PortalScale W H ε ζ Λ θ) :
    4 * (ζ * H) ≤ Λ * H := by
  linarith only [mul_le_mul_of_nonneg_right h.slack_le h.H_pos.le]

theorem PortalScale.theta_bound (h : PortalScale W H ε ζ Λ θ) :
    θ * H ≤ Λ * H :=
  mul_le_mul_of_nonneg_right h.theta_le h.H_pos.le

theorem PortalScale.unit (h : PortalScale W H ε ζ Λ θ) : 1 ≤ Λ * H :=
  h.error_ge.trans h.theta_bound

theorem PortalScale.pos (h : PortalScale W H ε ζ Λ θ) : 0 < Λ * H :=
  zero_lt_one.trans_le h.unit

theorem PortalScale.tiny (h : PortalScale W H ε ζ Λ θ) : 10^15 * (Λ * H) ≤ H :=
  h.eps_bound.trans (mul_le_of_le_one_left h.H_pos.le h.eps_le)

theorem PortalScale.radius (h : PortalScale W H ε ζ Λ θ) : 2 * √(Λ * H) ≤ H / 2 := by
  have hh : √(Λ * H) ≤ Λ * H :=
    le_of_sq_le_sq (by rw [Real.sq_sqrt h.pos.le]; exact le_self_pow₀ h.unit (by decide)) h.pos.le
  linarith only [hh, h.tiny, h.pos]

theorem PortalScale.sqrt_le (h : PortalScale W H ε ζ Λ θ) :
    H * √(W : ℝ) ≤ (W : ℝ) := by
  have he : H ≤ √(W : ℝ) := by
    refine le_of_sq_le_sq ?_ (Real.sqrt_nonneg _)
    rw [Real.sq_sqrt h.W_pos.le]
    exact (pow_le_pow_right₀ (by linarith only [h.height] : 1 ≤ H)
      (by decide : 2 ≤ 4)).trans h.width
  exact (mul_le_mul_of_nonneg_right he (Real.sqrt_nonneg _)).trans_eq (Real.mul_self_sqrt h.W_pos.le)

theorem PortalScale.ball (h : PortalScale W H ε ζ Λ θ) : 3 * H ≤ (W : ℝ)^2 :=
  (show 3 * H ≤ (W : ℝ) by linarith only [h.large, h.H_pos]).trans h.W_sq

end FPP3
