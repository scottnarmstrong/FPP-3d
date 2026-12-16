module

public import FPP3.Portal.Activation
import Mathlib.Tactic.Linarith

/-!
# A competing path that benefits from the middle lowering

A positive saving preserves a visit when the middle chord is restored.
Sending the old path through the three pins shows that the two guard
restorations must each cost almost a full pin.
-/

public section

open Real Set Metric

namespace FPP3

variable {X X₁ Y Z : RationalField} {W s t : ℚ} {H ε ζ Λ θ : ℝ} {a b x y z : BraidSpace}

theorem PortalGuards.middle_price (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hs : -1 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) (x y : BraidSpace) :
    rationalCost X s t x y = rationalCost Y s t x y :=
  (h.left.time.portal_price hst (.inr (by linarith only [hs])) x y).trans
    (h.right.time.portal_price hst (.inl (by linarith only [ht])) x y)

private theorem portal_both_costs (p : PortalScale W H ε ζ Λ θ)
    {A B P D L R M : ℝ} (hd : A + P + B ≤ D)
    (hl : L ≤ A + portalLoss H Λ) (hm : M ≤ P + portalLoss H Λ)
    (hr : R ≤ B + portalLoss H Λ)
    (hh : D + (3 - ε / 10) * H ≤ L + M + R) :
    A + (1 - ε / 2) * H ≤ L ∧ B + (1 - ε / 2) * H ≤ R := by
  unfold portalLoss at hl hm hr
  constructor <;> linarith only [hd, hl, hm, hr, hh, p.eps_bound, p.pos]

theorem PortalGuards.lower_path (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hZ : PortalLowering Y Z (-1/2) z H ε ζ Λ) (hab : dist a b ≤ (W : ℝ))
    (hg : 0 < rationalCost Y (-W) W a b - rationalCost Z (-W) W a b) :
    ∃ w, w (-W) = a ∧ w W = b ∧
      ActionLe Z w (Icc (-W) W) (-W) W (rationalCost Z (-W) W a b) ∧
      PortalFast Y (-4) z H ε Λ w ∧ PortalFast Y 3 z H ε Λ w := by
  have p := h.scale
  have hW : -W < W := by linarith only [p.W_rat]
  obtain ⟨w, ha, hb, hw⟩ := portal_path hZ.new hW a b
  refine ⟨w, ha, hb, hw, ?_⟩
  rcases (hZ.agreement p).symm.split hW.le hw with hy | ⟨s, t, P, hp, _, _, A, B, hA, hB, hd⟩
  · have hh := portal_action_price hW hy
    rw [ha, hb] at hh
    exact False.elim (by linarith only [hg, hh])
  have hs : -1 ≤ s := by linarith only [hp.1]
  have hst := hp.2.1
  have ht : t ≤ 1 := by linarith only [hp.2.2.1]
  have htW : t < W := by linarith only [p.W_rat, ht]
  obtain ⟨hl, hl'⟩ := h.left_restore hs (hst.le.trans ht) hA
  obtain ⟨hr, hr'⟩ := h.right_restore (hs.trans hst.le) ht hB
  have hm := hZ.segment p h.middle_error hp
  rw [← h.middle_price hs hst.le ht] at hm
  rw [ha] at hl hl'
  rw [hb] at hr hr'
  have he := rationalCost_triangle h.left.old.1 hst htW (w s) b (w t)
  have hc : rationalCost X (-W) s a (w s) + rationalCost X s W (w s) b ≤
      rationalCost X (-W) W a b + 6 * H := by
    linarith only [hl, hr, hm, he, hd, hg, h.price hW a b, p.loss_le, p.H_pos]
  have hh := h.triple hZ (t := s) ⟨by linarith only [hs], by linarith only [hst, ht]⟩
    hp.2.2.2.1 hab hc
  obtain ⟨h₁, h₂⟩ := portal_both_costs p hd hl hm hr (by linarith only [hh, he])
  exact ⟨(hl' h₁).1, hr' h₂⟩

end FPP3
