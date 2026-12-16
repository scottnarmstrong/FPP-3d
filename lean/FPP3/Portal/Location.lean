module

public import FPP3.Portal.Midpoint
import Mathlib.Tactic.Linarith

/-!
# Locating the old crossing before choosing a center

A rough envelope about the entry point suffices to find a grid center near
the crossing. The sharper envelope about that center is only needed later.
-/

public section

namespace FPP3

variable {X : RationalField} {W : ℚ} {H ε ζ Λ θ : ℝ} {a b z : BraidSpace}

theorem PortalRegular.locate (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hX : RegularField X) (ha : dist a z ≤ 2) (hab : dist a b ≤ (W : ℝ) / 10) :
    ∃ x, dist x a ≤ (W : ℝ) / 2 ∧
      rationalCost X (-W) 0 a x + rationalCost X 0 W x b ≤ rationalCost X (-W) W a b := by
  have hs : -W < 0 := by linarith only [p.W_rat]
  have ht : 0 < W := by linarith only [p.W_rat]
  obtain ⟨x, hx⟩ := (hX.1 (-W) 0 W hs ht a b).2
  have hc : rationalCost X (-W) 0 a x + rationalCost X 0 W x b ≤
      rationalCost X (-W) W a b := by
    rw [rationalCost_apply _ (hs.trans ht), rationalCost_apply _ hs, rationalCost_apply _ ht, hx]
  refine ⟨x, ?_, hc⟩
  rw [dist_comm]
  by_contra! hh
  have hp : 0 < dist a x := by linarith only [hh, p.W_ge]
  have h₁ := (abs_le.mp (h.rough p le_rfl hs ht.le a x)).1
  have h₂ := (abs_le.mp (h.rough p hs.le ht le_rfl x b)).1
  have h₃ := (abs_le.mp (h.rough p le_rfl (hs.trans ht) le_rfl a b)).2
  simp only [rationalError, Rat.cast_neg, Rat.cast_zero, sub_zero, zero_add,
    sub_neg_eq_add, ← two_mul] at h₁ h₂ h₃
  have he : kinetic W a x + kinetic W x b - kinetic (2 * W) a b ≤ dist a x / 16 := by
    have hu := dist_triangle x a z
    have hv := dist_triangle b a z
    rw [dist_comm x a] at hu
    rw [dist_comm b a] at hv
    linarith only [h₁, h₂, h₃, hc, hu, hv, ha, hab, p.W_ge, hh]
  have hm := (pow_le_pow_left₀ hp.le
    (show dist a x ≤ 2 * dist a x - dist a b by linarith only [hab, hh, p.W_ge]) 2).trans
    ((kinetic_midpoint_residual p.W_pos a x b).trans
      (mul_le_mul_of_nonneg_left he (by linarith only [p.W_ge])))
  have hd : dist a x * dist a x ≤ ((W : ℝ) / 4) * dist a x := by linarith only [hm]
  linarith only [le_of_mul_le_mul_right hd hp, hh, p.W_ge]

end FPP3
