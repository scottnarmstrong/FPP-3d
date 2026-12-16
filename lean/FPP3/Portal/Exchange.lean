module

public import FPP3.Portal.Contacts
public import FPP3.Portal.Location
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Exact exchange in a guarded block

One contact permits the exchange of prefixes. Two contacts permit the
exchange of both exterior chords, retaining the middle of each path in its
own field. The latter exchange proves maximality of the middle saving.
-/

public section

open Set Metric

namespace FPP3

variable {X X₁ X' X₁' Y Z : RationalField} {W s t l r : ℚ} {w w' : RationalTrajectory}
  {D D' H ε ζ Λ θ : ℝ} {a b a' b' z : BraidSpace}

private theorem portal_two_actions (hs : s < l) (ht : l < t)
    (hw : ActionLe X w (Icc s t) s t D) :
    rationalCost X s l (w s) (w l) + rationalCost X l t (w l) (w t) ≤ D := by
  obtain ⟨_, _, ha, hb, hc⟩ := actionLe_split hs.le ht.le hw
  exact (add_le_add (portal_action_price hs ha) (portal_action_price ht hb)).trans hc

private theorem portal_three_actions (hs : s < l) (hl : l < r) (ht : r < t)
    (hw : ActionLe X w (Icc s t) s t D) :
    rationalCost X s l (w s) (w l) + rationalCost X l r (w l) (w r) +
      rationalCost X r t (w r) (w t) ≤ D := by
  obtain ⟨_, _, ha, hb, hc⟩ := actionLe_split (hs.trans hl).le ht.le hw
  exact (add_le_add (portal_two_actions hs hl ha) (portal_action_price ht hb)).trans hc

private theorem portal_cross_actions (hY : RegularField Y) (hW : 1000000 ≤ W)
    (hw : ActionLe Y w (Icc (-W) W) (-W) W D)
    (hw' : ActionLe Y w' (Icc (-W) W) (-W) W D')
    (hm : (trackGraph (-4) (-3) w ∩ trackGraph (-4) (-3) w').Nonempty) :
    rationalCost Y (-W) W (w (-W)) (w' W) + rationalCost Y (-W) W (w' (-W)) (w W) ≤
      D + D' := by
  refine le_of_forall_pos_le_add fun δ hδ => ?_
  obtain ⟨s, hs, t, ht, h₁, h₂⟩ :=
    portal_left_contact hY hW hm (w (-W)) (w' (-W)) (show 0 < δ / 2 by positivity)
  have hs₁ : -W < s := by linarith only [hW, hs.1]
  have hs₂ : s < W := by linarith only [hW, hs.2]
  have ht₁ : -W < t := by linarith only [hW, ht.1]
  have ht₂ : t < W := by linarith only [hW, ht.2]
  have h₃ := rationalCost_triangle hY.1 ht₁ ht₂ (w (-W)) (w' W) (w' t)
  have h₄ := rationalCost_triangle hY.1 hs₁ hs₂ (w' (-W)) (w W) (w s)
  linarith only [h₁, h₂, h₃, h₄, portal_two_actions hs₁ hs₂ hw, portal_two_actions ht₁ ht₂ hw']

private theorem portal_exchange_actions (hZ : PortalLowering Y Z (-1/2) z H ε ζ Λ)
    (hW : 1000000 ≤ W)
    (hw : ActionLe Y w (Icc (-W) W) (-W) W D)
    (hw' : ActionLe Z w' (Icc (-W) W) (-W) W D')
    (hL : (trackGraph (-4) (-3) w ∩ trackGraph (-4) (-3) w').Nonempty)
    (hR : (trackGraph 3 4 w ∩ trackGraph 3 4 w').Nonempty) :
    rationalCost Z (-W) W (w (-W)) (w W) + rationalCost Y (-W) W (w' (-W)) (w' W) ≤
      D + D' := by
  refine le_of_forall_pos_le_add fun δ hδ => ?_
  have hδ' : 0 < δ / 4 := by positivity
  obtain ⟨l, hl, l', hl', h₁, h₂⟩ :=
    portal_left_contact hZ.old hW hL (w (-W)) (w' (-W)) hδ'
  obtain ⟨r, hr, r', hr', h₃, h₄⟩ :=
    portal_right_contact hZ.old hW hR (w W) (w' W) hδ'
  have ha : -W < l := by linarith only [hW, hl.1]
  have hb : l < r := by linarith only [hl.2, hr.1]
  have hc : r < W := by linarith only [hW, hr.2]
  have ha' : -W < l' := by linarith only [hW, hl'.1]
  have hb' : l' < r' := by linarith only [hl'.2, hr'.1]
  have hc' : r' < W := by linarith only [hW, hr'.2]
  have h₅ := portal_three_actions ha hb hc hw
  have h₆ := portal_three_actions ha' hb' hc' hw'
  have h₇ := rationalCost_three hZ.old.1 ha hb hc (w' (-W)) (w' W) (w l) (w r)
  have h₈ := rationalCost_three hZ.new.1 ha' hb' hc' (w (-W)) (w W) (w' l') (w' r')
  rw [← hZ.time.portal_price ha'.le (.inl (by linarith only [hl'.2])),
    ← hZ.time.portal_price hc'.le (.inr (by linarith only [hr'.1]))] at h₆ h₈
  linarith only [h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈]

theorem PortalGuards.cross (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (h' : PortalGuards X' X₁' Y W z H ε ζ Λ θ)
    (hc : (2 - ε / 10) * H ≤ rationalCost X (-W) W a b - rationalCost Y (-W) W a b)
    (hc' : (2 - ε / 10) * H ≤ rationalCost X' (-W) W a' b' - rationalCost Y (-W) W a' b') :
    rationalCost Y (-W) W a b' + rationalCost Y (-W) W a' b ≤
      rationalCost Y (-W) W a b + rationalCost Y (-W) W a' b' := by
  obtain ⟨w, ha, hb, hw, hl, _⟩ := h.active_path hc
  obtain ⟨w', ha', hb', hw', hl', _⟩ := h'.active_path hc'
  have hs := portal_cross_actions h.right.new h.scale.W_rat hw hw' (h.meet_left hl hl')
  rwa [ha, hb, ha', hb'] at hs

theorem PortalGuards.maximal (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hZ : PortalLowering Y Z (-1/2) z H ε ζ Λ) (hab : dist a b ≤ (W : ℝ) / 10)
    (hc : (2 - ε / 10) * H ≤ rationalCost X (-W) W a b - rationalCost Y (-W) W a b) :
    1 ≤ rationalCost Y (-W) W a b - rationalCost Z (-W) W a b ∧
      ∀ a' b', dist a' b' ≤ (W : ℝ) →
        rationalCost Y (-W) W a' b' - rationalCost Z (-W) W a' b' ≤
          rationalCost Y (-W) W a b - rationalCost Z (-W) W a b := by
  have hg := h.gain hZ hab hc
  refine ⟨hg, ?_⟩
  intro a' b' hab'
  by_cases hg' : 0 < rationalCost Y (-W) W a' b' - rationalCost Z (-W) W a' b'
  · obtain ⟨w, ha, hb, hw, hl, hr, _⟩ := h.active_path hc
    obtain ⟨w', ha', hb', hw', hl', hr'⟩ := h.lower_path hZ hab' hg'
    have hs := portal_exchange_actions hZ h.scale.W_rat hw hw'
      (h.meet_left hl hl') (h.meet_right hr hr')
    rw [ha, hb, ha', hb'] at hs
    linarith only [hs]
  exact (not_lt.mp hg').trans (zero_le_one.trans hg)

end FPP3
