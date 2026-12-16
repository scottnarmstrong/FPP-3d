module

public import FPP3.Portal.Pin
public import FPP3.Braids.MarkConnections
import Mathlib.Tactic.Linarith

/-!
# Restoring one pin with a visit retained

When the gain is large, the restored path can still be required to visit
a point close to the center. We use the first endpoint of the retained chord.
-/

@[expose] public section

open Real Set Metric

namespace FPP3

noncomputable def portalLoss (H Λ : ℝ) : ℝ := H + 10 * (Λ * H)

/-- A cheap subinterval of the indicated unit layer along the specified path. -/
def PortalFast (Y : RationalField) (o : ℚ) (z : BraidSpace) (H ε Λ : ℝ)
    (w : RationalTrajectory) : Prop :=
  ∃ l r D, InteriorSegment Y o (o + 1) z (2 * √(Λ * H)) l r w D ∧
    D ≤ kineticLink w l r - (1 - ε) * H

variable {X Y : RationalField} {W s t o a b l r : ℚ} {H ε ζ Λ θ D P : ℝ}
    {x y z : BraidSpace} {w : RationalTrajectory}

theorem PortalScale.loss_pos (p : PortalScale W H ε ζ Λ θ) : 0 < portalLoss H Λ := by
  unfold portalLoss
  linarith only [p.H_pos, p.pos]

theorem PortalScale.loss_le (p : PortalScale W H ε ζ Λ θ) : portalLoss H Λ ≤ 3 * H / 2 := by
  unfold portalLoss
  linarith only [p.tiny, p.pos]

theorem portal_action_price (hst : s < t) (hw : ActionLe X w (Icc s t) s t D) :
    rationalCost X s t (w s) (w t) ≤ D := by
  rw [rationalCost_apply _ hst]
  exact actionLe_link hw (left_mem_Icc.mpr hst.le) (right_mem_Icc.mpr hst.le) hst

theorem portal_path (hX : RegularField X) (hst : s < t) (x y : BraidSpace) :
    ∃ w, w s = x ∧ w t = y ∧
      ActionLe X w (Icc s t) s t (rationalCost X s t x y) := by
  rw [rationalCost_apply _ hst]
  exact (rational_action_min hX.1 hst x y _).mp le_rfl

theorem SameTimeExterior.portal_price (he : SameTimeExterior (a : ℝ) (b : ℝ) X Y)
    (hst : s ≤ t) (hd : t ≤ a ∨ b ≤ s) (x y : BraidSpace) :
    rationalCost X s t x y = rationalCost Y s t x y :=
  (sub_eq_zero.mp (abs_nonpos_iff.mp (he.slice hst hd x y))).symm

theorem SameTimeExterior.portal_error (he : SameTimeExterior (a : ℝ) (b : ℝ) X Y)
    (hd : t ≤ a ∨ b ≤ s) {R M : ℝ} (h : CylinderError X s t z R M) :
    CylinderError Y s t z R M := by
  intro l r hl hlr hr x y hx hy
  rw [rationalError, ← he.portal_price hlr.le (hd.imp (hr.trans ·) (·.trans hl))]
  exact h _ _ hl hlr hr _ _ hx hy

theorem PortalFast.transfer (hf : PortalFast X o z H ε Λ w)
    (he : SameTimeExterior (a : ℝ) (b : ℝ) X Y) (hd : o + 1 ≤ a ∨ b ≤ o) :
    PortalFast Y o z H ε Λ w := by
  obtain ⟨l, r, D, ⟨hl, hlr, hr, hx, hy, hw⟩, hD⟩ := hf
  exact ⟨l, r, D, ⟨hl, hlr, hr, hx, hy, he.action hlr.le
    (hd.imp (hr.trans ·) (·.trans hl)) hw⟩, hD⟩

theorem PortalLowering.segment (h : PortalLowering X Y o z H ε ζ Λ)
    (p : PortalScale W H ε ζ Λ θ) (he : CylinderError X o (o + 1) z (3 * H) (6 * (Λ * H)))
    (hw : InteriorSegment Y o (o + 1) z (2 * √(Λ * H)) l r w P) :
    rationalCost X l r (w l) (w r) ≤ P + portalLoss H Λ := by
  have h₁ := (h.meeting p he).1 _ _ _ _ hw
  obtain ⟨hl, hlr, hr, hx, hy, _⟩ := hw
  have hR : 2 * √(Λ * H) ≤ 3 * H := by linarith only [p.radius, p.H_pos]
  have h₂ := he.upper hl hlr hr (hx.trans hR) (hy.trans hR)
  unfold kineticLink at h₁
  unfold portalLoss
  linarith only [h₁, h₂, p.slack_bound, p.pos]

theorem PortalLowering.restore (h : PortalLowering X Y o z H ε ζ Λ)
    (p : PortalScale W H ε ζ Λ θ) (he : CylinderError X o (o + 1) z (3 * H) (6 * (Λ * H)))
    (hs : s < o) (ht : o + 1 < t) (hw : ActionLe Y w (Icc s t) s t D) :
    rationalCost X s t (w s) (w t) ≤ D + portalLoss H Λ ∧
    (D + (1 - ε / 2) * H ≤ rationalCost X s t (w s) (w t) →
      PortalFast Y o z H ε Λ w ∧
      ∃ l ∈ Icc o (o + 1), dist (w l) z ≤ 2 * √(Λ * H) ∧
        rationalCost X s l (w s) (w l) + rationalCost X l t (w l) (w t) ≤ D + portalLoss H Λ) := by
  have hst : s < t := by linarith only [hs, ht]
  rcases (h.agreement p).symm.split hst.le hw with h₀ | ⟨l, r, P, hp, _, _, U, V, hu, hv, hc⟩
  · have hh := portal_action_price hst h₀
    have heps := mul_le_of_le_one_left p.H_pos.le p.eps_le
    exact ⟨hh.trans (le_add_of_nonneg_right p.loss_pos.le),
      fun hd => False.elim (by linarith only [hh, hd, p.H_pos, heps])⟩
  have hl := hs.trans_le hp.1
  have hr := hp.2.2.1.trans_lt ht
  have h₁ := portal_action_price hl hu
  have h₂ := portal_action_price hr hv
  have h₃ := rationalCost_triangle h.old.1 hp.2.1 hr (w l) (w t) (w r)
  have h₄ := rationalCost_triangle h.old.1 hl (hp.2.1.trans hr) (w s) (w t) (w l)
  have h₅ := h.segment p he hp
  have hloss : rationalCost X s l (w s) (w l) + rationalCost X l t (w l) (w t) ≤
      D + portalLoss H Λ := by linarith only [hc, h₁, h₂, h₃, h₅]
  refine ⟨h₄.trans hloss, fun hd => ⟨⟨l, r, P, hp, ?_⟩,
    l, ⟨hp.1, hp.2.1.le.trans hp.2.2.1⟩, hp.2.2.2.1, hloss⟩⟩
  have hR : 2 * √(Λ * H) ≤ 3 * H := by linarith only [p.radius, p.H_pos]
  have h₆ := he.upper hp.1 hp.2.1 hp.2.2.1
    (hp.2.2.2.1.trans hR) (hp.2.2.2.2.1.trans hR)
  unfold kineticLink
  linarith only [hd, hc, h₁, h₂, h₃, h₄, h₆, p.eps_bound, p.pos]

end FPP3
