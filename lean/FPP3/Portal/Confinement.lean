module

public import FPP3.Portal.Guards
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# Location of an arc that can profit from a pin

A visit gives a competitor in the old field through a point close to the
center. Even when the original endpoints are remote, the global error bound
can be absorbed in the kinetic cost of reaching that point.
-/

public section

open Real Set Metric

namespace FPP3

variable {X X₁ Y : RationalField} {W t : ℚ} {H ε ζ Λ θ : ℝ} {a b x z : BraidSpace}

private theorem portal_distance_sq {d W : ℝ} (hd : 0 < d) (hu : d ≤ 2 * W)
    (x y : BraidSpace) : dist x y ^ 2 ≤ 4 * W * kinetic d x y := by
  have hp := kinetic_nonneg hd x y
  calc
    _ = 2 * d * kinetic d x y := by unfold kinetic; field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith only [hu]) hp

private theorem portal_triangle_sq (a x z : BraidSpace) :
    dist a z ^ 2 ≤ 2 * dist a x ^ 2 + 2 * dist x z ^ 2 := by
  have h := pow_le_pow_left₀ dist_nonneg (dist_triangle a x z) 2
  linarith only [h, sq_nonneg (dist a x - dist x z)]

theorem PortalRegular.visit_cost (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (ht : t ∈ Icc (-4 : ℚ) 4) (hx : dist x z ≤ 2 * √(Λ * H))
    (hc : rationalCost X (-W) t a x + rationalCost X t W x b ≤
      rationalCost X (-W) W a b + 6 * H) :
    dist a z ^ 2 + dist b z ^ 2 ≤ 3 * dist a b ^ 2 + (W : ℝ)^2 / 100 := by
  have hW := p.W_pos
  have hl : -W < t := by linarith only [p.W_rat, ht.1]
  have hr : t < W := by linarith only [p.W_rat, ht.2]
  have hl' : - (W : ℝ) < t := by exact_mod_cast hl
  have hr' : (t : ℝ) < W := by exact_mod_cast hr
  have hx' : dist x z ≤ (W : ℝ) / 1000000 := by
    linarith only [hx, p.radius, p.large, p.H_pos]
  have hl₀ := (abs_le.mp (h.rough p le_rfl hl hr.le a x)).1
  have hr₀ := (abs_le.mp (h.rough p hl.le hr le_rfl x b)).1
  have hh₀ := (abs_le.mp (h.rough p le_rfl (hl.trans hr) le_rfl a b)).2
  simp only [rationalError, Rat.cast_neg] at hl₀ hr₀ hh₀
  have he : kinetic ((t : ℝ) - -W) a x + kinetic ((W : ℝ) - t) x b ≤
      kinetic ((W : ℝ) - -W) a b +
        (11 * W + 2 * dist a z + 2 * dist b z) / 1000000 := by
    linarith only [hl₀, hr₀, hh₀, hc, p.large, hx', hW]
  have hd := mul_le_mul_of_nonneg_left he (show 0 ≤ 4 * (W : ℝ) by positivity)
  have heq : 4 * (W : ℝ) * kinetic ((W : ℝ) - -W) a b = dist a b ^ 2 := by
    unfold kinetic
    rw [show (W : ℝ) - -W = 2 * (W : ℝ) by ring]
    field_simp
    ring
  rw [mul_add, mul_add, heq] at hd
  have h₁ := portal_distance_sq (sub_pos.mpr hl')
    (show (t : ℝ) - -W ≤ 2 * (W : ℝ) by linarith only [hr']) a x
  have h₂ := portal_distance_sq (sub_pos.mpr hr')
    (show (W : ℝ) - t ≤ 2 * (W : ℝ) by linarith only [hl']) x b
  rw [dist_comm x b] at h₂
  have h₃ := pow_le_pow_left₀ dist_nonneg hx' 2
  linarith only [hd, h₁, h₂, h₃, portal_triangle_sq a x z, portal_triangle_sq b x z,
    sq_nonneg ((W : ℝ) - dist a z), sq_nonneg ((W : ℝ) - dist b z),
    sq_nonneg (dist a b), sq_nonneg (dist a z), sq_nonneg (dist b z), sq_nonneg (W : ℝ)]

theorem PortalRegular.visit_bound (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (ht : t ∈ Icc (-4 : ℚ) 4) (hx : dist x z ≤ 2 * √(Λ * H))
    (hc : rationalCost X (-W) t a x + rationalCost X t W x b ≤
      rationalCost X (-W) W a b + 6 * H) (hab : dist a b ≤ (W : ℝ)) :
    dist a z ≤ 2 * (W : ℝ) ∧ dist b z ≤ 2 * (W : ℝ) := by
  have hW := p.W_pos
  have hh := h.visit_cost p ht hx hc
  have he := pow_le_pow_left₀ dist_nonneg hab 2
  constructor <;> apply le_of_sq_le_sq _ (by positivity) <;>
    linarith only [hh, he, sq_nonneg (dist a z), sq_nonneg (dist b z), sq_nonneg (W : ℝ)]

theorem PortalGuards.active_path (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hc : (2 - ε / 10) * H ≤ rationalCost X (-W) W a b - rationalCost Y (-W) W a b) :
    ∃ w, w (-W) = a ∧ w W = b ∧
      ActionLe Y w (Icc (-W) W) (-W) W (rationalCost Y (-W) W a b) ∧
      PortalFast Y (-4) z H ε Λ w ∧ PortalFast Y 3 z H ε Λ w ∧
      ∃ l ∈ Icc (-4 : ℚ) (-3), dist (w l) z ≤ 2 * √(Λ * H) ∧
        rationalCost X (-W) l a (w l) + rationalCost X l W (w l) b ≤
          rationalCost Y (-W) W a b + 2 * portalLoss H Λ := by
  have hW : -W < W := by linarith only [h.scale.W_rat]
  obtain ⟨w, hw, hw', ha⟩ := portal_path h.right.new hW a b
  have hh := (h.compare ha).2
  rw [hw, hw'] at hh
  exact ⟨w, hw, hw', ha, hh (by linarith only [hc])⟩

theorem PortalGuards.endpoints (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hab : dist a b ≤ (W : ℝ) / 10)
    (hc : (2 - ε / 10) * H ≤ rationalCost X (-W) W a b - rationalCost Y (-W) W a b) :
    dist a z ≤ (W : ℝ) / 3 ∧ dist b z ≤ (W : ℝ) / 3 := by
  have hW := h.scale.W_pos
  obtain ⟨w, _, _, _, _, _, l, hl, hx, hp⟩ := h.active_path hc
  have hh := h.reg.visit_cost h.scale (t := l) (a := a) (b := b)
    ⟨hl.1, by linarith only [hl.2]⟩ hx
    (by linarith only [hp, h.price (show -W < W by linarith only [h.scale.W_rat]) a b,
      h.scale.loss_le, h.scale.H_pos])
  have he := pow_le_pow_left₀ dist_nonneg hab 2
  constructor <;> apply le_of_sq_le_sq _ (by positivity) <;>
    linarith only [hh, he, sq_nonneg (dist a z), sq_nonneg (dist b z), sq_nonneg (W : ℝ)]

end FPP3
