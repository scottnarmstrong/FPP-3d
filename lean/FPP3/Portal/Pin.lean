module

public import FPP3.Portal.Errors
public import FPP3.Braids.LocalRegular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Contact inside a translated pin

The fast test is made at the origin after spatial translation. Exterior
agreement and the old correction estimate allow the detour argument in
`MeetingLayer` to handle segments that leave the test ball.
-/

public section

open Real Set Metric

namespace FPP3

variable {X Y : RationalField} {W s t o a b : ℚ} {H ε ζ Λ θ D R F J : ℝ}
    {z : BraidSpace} {w : RationalTrajectory}

private theorem portal_translate_action (hst : s ≤ t) :
    ActionLe (translateRational 0 z X) w (Icc s t) s t D ↔
      ActionLe X (fun i => w i + z) (Icc s t) s t D := by
  constructor
  · intro h
    simpa only [add_zero, sub_zero] using translated_action hst h
  intro h
  obtain ⟨p, hp, hw⟩ := (actionLe_interval_iff hst).mp h
  refine actionLe_of_budget ⟨p, hp, ?_⟩
  intro l hl m hm hlm
  have he := translated_cost 0 z X l m (w l) (w m)
  rw [add_zero, add_zero, rationalCost_apply _ hlm, rationalCost_apply _ hlm] at he
  change translateRational 0 z X (rationalStep l m hlm) (w l, w m) ≤ p m - p l
  rw [he]
  exact hw _ hl _ hm hlm

private theorem portal_shift_segment (h : InteriorSegment X a b z R s t w D) (hR : R ≤ H / 2) :
    InteriorSegment (translateRational 0 z X) a b 0 (H / 2) s t (fun i => w i - z) D := by
  obtain ⟨hs, hst, ht, hx, hy, hw⟩ := h
  refine ⟨hs, hst, ht, ?_, ?_, (portal_translate_action hst.le).mpr ?_⟩
  · rw [dist_zero_right, ← dist_eq_norm]
    exact hx.trans hR
  · rw [dist_zero_right, ← dist_eq_norm]
    exact hy.trans hR
  simpa only [sub_add_cancel] using hw

private theorem portal_shift_graph (s t : ℚ) (w : RationalTrajectory) (z : BraidSpace) :
    trackGraph s t (fun i => w i - z) ⊆
      (fun p : ℝ × BraidSpace => (p.1, p.2 + z)) ⁻¹' trackGraph s t w := by
  refine closure_minimal ?_ (isClosed_closure.preimage
    (continuous_fst.prodMk (continuous_snd.add continuous_const)))
  rintro _ ⟨i, hi, rfl⟩
  simpa only [mem_preimage, sub_add_cancel] using trackGraph_mem hi w

private theorem portal_shift_kinetic (s t : ℚ) (w : RationalTrajectory) (z : BraidSpace) :
    kineticLink (fun i => w i - z) s t = kineticLink w s t := by
  simp only [kineticLink, kinetic, dist_sub_right]

theorem MeetingLayer.portal_shift (h : MeetingLayer (translateRational 0 z X) a b 0 (H / 2) F J)
    (hR : R ≤ H / 2) : MeetingLayer X a b z R F J := by
  constructor
  · intro s t w D hw
    have hh := h.1 _ _ _ _ (portal_shift_segment hw hR)
    rwa [portal_shift_kinetic] at hh
  intro s t w D hw hd s' t' w' D' hw' hd'
  obtain ⟨p, hp, hp'⟩ := h.2 _ _ _ _ (portal_shift_segment hw hR)
    (by rwa [portal_shift_kinetic]) _ _ _ _ (portal_shift_segment hw' hR)
    (by rwa [portal_shift_kinetic])
  exact ⟨_, portal_shift_graph s t w z hp, portal_shift_graph s' t' w' z hp'⟩

theorem PortalLowering.agreement (h : PortalLowering X Y o z H ε ζ Λ)
    (p : PortalScale W H ε ζ Λ θ) :
    CylinderAgreement X Y o (o + 1) z (2 * √(Λ * H)) := by
  refine ⟨by linarith, mul_pos (by norm_num) (Real.sqrt_pos_of_pos p.pos),
    h.old, h.new, h.time, ?_⟩
  rw [mul_div_cancel_left₀ _ (by norm_num : (2 : ℝ) ≠ 0)]
  exact h.space

theorem PortalLowering.meeting (h : PortalLowering X Y o z H ε ζ Λ)
    (p : PortalScale W H ε ζ Λ θ) (he : CylinderError X o (o + 1) z (3 * H) (6 * (Λ * H))) :
    MeetingLayer Y o (o + 1) z (2 * √(Λ * H)) ((1 + ζ) * H) ((1 - ε) * H) := by
  have hD : DetourControl (translateRational 0 z X) (translateRational 0 z Y) o H ((1 + ζ) * H) := by
    refine ⟨by linarith only [p.height], by linarith only [p.slack_bound, p.tiny, p.pos],
      (h.new.translate 0 z).2.1, fun hv => h.fast (Or.inl (Or.inl (fastCheap_subset _ _ _ hv))),
      ?_, ?_⟩
    · intro s t hst B U w hw D
      rw [portal_translate_action hst.le, portal_translate_action hst.le]
      refine h.space.all h.old.2.1 h.new.2.1 hst ?_ D
      intro i hi
      have hh := hw.2.1 i hi
      rw [mem_compl_iff, mem_ball, dist_zero_right, not_lt] at hh
      rw [mem_compl_iff, mem_ball, not_lt]
      change √(Λ * H) ≤ dist (w i + z) z
      rw [dist_eq_norm, add_sub_cancel_right]
      linarith only [p.radius, hh]
    intro s t hs hst ht x y hx hy
    rw [translated_error, add_zero, add_zero]
    refine (he _ _ hs hst ht _ _ ?_ ?_).trans (by linarith only [p.tiny, p.pos])
    · simpa only [dist_eq_norm, add_sub_cancel_right, sub_zero] using hx
    simpa only [dist_eq_norm, add_sub_cancel_right, sub_zero] using hy
  exact (hD.layer (mul_nonneg (sub_nonneg.mpr p.eps_le) p.H_pos.le)
    (of_not_not fun hf => h.fast (Or.inr hf))).portal_shift p.radius

end FPP3
