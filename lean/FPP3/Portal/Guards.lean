module

public import FPP3.Portal.Restore
public import FPP3.Braids.MeetingNet
import Mathlib.Tactic.Linarith

/-!
# The two guards

We restore the two sides of the block separately. This keeps both fast
segments on the given trajectory, including when a middle chord is omitted.
-/

public section

open Real Set Metric

namespace FPP3

variable {X X₁ Y : RationalField} {W s t o : ℚ} {H ε ζ Λ θ D : ℝ}
    {x y z : BraidSpace} {w w' : RationalTrajectory}

theorem PortalGuards.price (h : PortalGuards X X₁ Y W z H ε ζ Λ θ) (hst : s < t)
    (x y : BraidSpace) : rationalCost Y s t x y ≤ rationalCost X s t x y :=
  (h.right.mono.price hst x y).trans (h.left.mono.price hst x y)

theorem PortalGuards.left_error (h : PortalGuards X X₁ Y W z H ε ζ Λ θ) :
    CylinderError X (-4) (-4 + 1) z (3 * H) (6 * (Λ * H)) :=
  h.reg.band h.scale le_rfl (by norm_num)

theorem PortalGuards.right_error (h : PortalGuards X X₁ Y W z H ε ζ Λ θ) :
    CylinderError X₁ 3 (3 + 1) z (3 * H) (6 * (Λ * H)) :=
  h.left.time.portal_error (.inr (by norm_num)) (h.reg.band h.scale (by norm_num) le_rfl)

theorem PortalGuards.middle_error (h : PortalGuards X X₁ Y W z H ε ζ Λ θ) :
    CylinderError Y (-1/2) (-1/2 + 1) z (3 * H) (6 * (Λ * H)) :=
  h.right.time.portal_error (.inl (by norm_num))
    (h.left.time.portal_error (.inr (by norm_num))
      (h.reg.band h.scale (by norm_num) (by norm_num)))

theorem PortalGuards.left_restore (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hs : -1 ≤ s) (ht : s ≤ 1) (hw : ActionLe Y w (Icc (-W) s) (-W) s D) :
    rationalCost X (-W) s (w (-W)) (w s) ≤ D + portalLoss H Λ ∧
    (D + (1 - ε / 2) * H ≤ rationalCost X (-W) s (w (-W)) (w s) →
      PortalFast Y (-4) z H ε Λ w ∧
      ∃ l ∈ Icc (-4 : ℚ) (-3), dist (w l) z ≤ 2 * √(Λ * H) ∧
        rationalCost X (-W) l (w (-W)) (w l) + rationalCost X l s (w l) (w s) ≤
          D + portalLoss H Λ) := by
  have hw' := h.right.time.symm.action (by linarith only [hs, h.scale.W_rat])
    (.inl (by linarith only [ht])) hw
  obtain ⟨hl, hh⟩ := h.left.restore h.scale h.left_error
    (by linarith only [h.scale.W_rat]) (by linarith only [hs]) hw'
  refine ⟨hl, fun hd => ⟨(hh hd).1.transfer h.right.time (.inl (by norm_num)), ?_⟩⟩
  simpa only [show (-4 : ℚ) + 1 = -3 by norm_num] using (hh hd).2

theorem PortalGuards.right_restore (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hs : -1 ≤ s) (ht : s ≤ 1) (hw : ActionLe Y w (Icc s W) s W D) :
    rationalCost X s W (w s) (w W) ≤ D + portalLoss H Λ ∧
    (D + (1 - ε / 2) * H ≤ rationalCost X s W (w s) (w W) → PortalFast Y 3 z H ε Λ w) := by
  rw [h.left.time.portal_price (by linarith only [ht, h.scale.W_rat])
    (.inr (by linarith only [hs]))]
  obtain ⟨hr, hh⟩ := h.right.restore h.scale h.right_error
    (by linarith only [ht]) (by linarith only [h.scale.W_rat]) hw
  exact ⟨hr, fun hd => (hh hd).1⟩

theorem PortalFast.meet (h : PortalFast Y o z H ε Λ w) (h' : PortalFast Y o z H ε Λ w')
    (hm : MeetingLayer Y o (o + 1) z (2 * √(Λ * H)) ((1 + ζ) * H) ((1 - ε) * H)) :
    (trackGraph o (o + 1) w ∩ trackGraph o (o + 1) w').Nonempty := by
  obtain ⟨l, r, D, hl, hd⟩ := h
  obtain ⟨l', r', D', hl', hd'⟩ := h'
  obtain ⟨p, hp, hp'⟩ := hm.2 _ _ _ _ hl hd _ _ _ _ hl' hd'
  exact ⟨p, trackGraph_mono hl.1 hl.2.2.1 w hp, trackGraph_mono hl'.1 hl'.2.2.1 w' hp'⟩

theorem PortalGuards.meet_left (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hw : PortalFast Y (-4) z H ε Λ w) (hw' : PortalFast Y (-4) z H ε Λ w') :
    (trackGraph (-4) (-3) w ∩ trackGraph (-4) (-3) w').Nonempty := by
  have hm := h.left.meeting h.scale h.left_error
  simpa only [show (-4 : ℚ) + 1 = -3 by norm_num] using
    (hw.transfer h.right.time.symm (.inl (by norm_num))).meet
      (hw'.transfer h.right.time.symm (.inl (by norm_num))) hm

theorem PortalGuards.meet_right (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hw : PortalFast Y 3 z H ε Λ w) (hw' : PortalFast Y 3 z H ε Λ w') :
    (trackGraph 3 4 w ∩ trackGraph 3 4 w').Nonempty := by
  simpa only [show (3 : ℚ) + 1 = 4 by norm_num] using
    hw.meet hw' (h.right.meeting h.scale h.right_error)

theorem PortalGuards.compare (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hw : ActionLe Y w (Icc (-W) W) (-W) W D) :
    rationalCost X (-W) W (w (-W)) (w W) ≤ D + 2 * portalLoss H Λ ∧
    (D + (2 - ε / 10) * H ≤ rationalCost X (-W) W (w (-W)) (w W) →
      PortalFast Y (-4) z H ε Λ w ∧ PortalFast Y 3 z H ε Λ w ∧
      ∃ l ∈ Icc (-4 : ℚ) (-3), dist (w l) z ≤ 2 * √(Λ * H) ∧
        rationalCost X (-W) l (w (-W)) (w l) + rationalCost X l W (w l) (w W) ≤
          D + 2 * portalLoss H Λ) := by
  have h₀ : -W < 0 := by linarith only [h.scale.W_rat]
  have h₁ : 0 < W := by linarith only [h.scale.W_rat]
  obtain ⟨A, B, hA, hB, hab⟩ := actionLe_split h₀.le h₁.le hw
  obtain ⟨hl, hl'⟩ := h.left_restore (by norm_num) (by norm_num) hA
  obtain ⟨hr, hr'⟩ := h.right_restore (by norm_num) (by norm_num) hB
  have ht := rationalCost_triangle h.left.old.1 h₀ h₁ (w (-W)) (w W) (w 0)
  refine ⟨by linarith only [hl, hr, hab, ht], ?_⟩
  intro hd
  have hm : portalLoss H Λ ≤ (1 + ε / 10) * H := by
    unfold portalLoss
    linarith only [h.scale.eps_bound, h.scale.pos]
  obtain ⟨hf, l, hh, hx, hc⟩ := hl' (by linarith only [hd, ht, hr, hab, hm, h.scale.eps_bound,
    h.scale.pos])
  refine ⟨hf, hr' (by linarith only [hd, ht, hl, hab, hm, h.scale.eps_bound, h.scale.pos]),
    l, hh, hx, ?_⟩
  have hlt : l < 0 := by linarith only [hh.2]
  linarith only [rationalCost_triangle h.left.old.1 hlt h₁ (w l) (w W) (w 0), hc, hr, hab]

theorem PortalGuards.saving_le (h : PortalGuards X X₁ Y W z H ε ζ Λ θ) (x y : BraidSpace) :
    rationalCost X (-W) W x y - rationalCost Y (-W) W x y ≤ 3 * H := by
  have hW : -W < W := by linarith only [h.scale.W_rat]
  obtain ⟨w, hw, hw', ha⟩ := portal_path h.right.new hW x y
  have hh := (h.compare ha).1
  rw [hw, hw'] at hh
  linarith only [hh, h.scale.loss_le]

end FPP3
