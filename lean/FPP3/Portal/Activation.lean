module

public import FPP3.Portal.Shorten
public import FPP3.Portal.Confinement
import Mathlib.Tactic.Linarith

/-!
# Activating a block and making the third change

Shorten the two parts of an old path through the visit and connect them through
all available pins. The same comparison applies at a visit retained when
restoring the guards and at one retained when restoring the middle.
-/

public section

open Real Set Metric

namespace FPP3

variable {X X₁ Y Z : RationalField} {W t : ℚ} {H ε ζ Λ θ : ℝ} {a b x z : BraidSpace}

theorem PortalRegular.approach (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hX : RationalComposes X) (ht : t ∈ Icc (-4 : ℚ) 4)
    (hx : dist x z ≤ 2 * √(Λ * H)) (ha : dist a z ≤ 2 * (W : ℝ)) (hb : dist b z ≤ 2 * (W : ℝ)) :
    rationalCost X (-W) (-4) a z + rationalCost X 4 W z b ≤
      rationalCost X (-W) t a x + rationalCost X t W x b + 2 * 10^7 * (Λ * H) := by
  have hl : -W < (-4 : ℚ) := by linarith only [p.W_rat]
  have hr : (4 : ℚ) < W := by linarith only [p.W_rat]
  have hW : -W ≤ W := by linarith only [p.W_rat]
  have h₁ : (-4 : ℝ) ≤ t := by exact_mod_cast ht.1
  have h₂ : (t : ℝ) ≤ 4 := by exact_mod_cast ht.2
  have hd : arcDuration t (-W) = (t : ℝ) - -W := by
    rw [arcDuration_comm, arcDuration_ordered (hl.le.trans ht.1), Rat.cast_neg]
  have he := arcDuration_ordered (ht.2.trans hr.le)
  have h₃ := h.shorten p hX ht ⟨le_rfl, by norm_num⟩ hx (left_mem_Icc.mpr hW)
    (.inr ⟨hl, ht.1⟩) (by linarith only [hd, h₁, p.W_ge]) (by linarith only [hd, h₂, p.W_ge]) ha
  have h₄ := h.shorten p hX ht ⟨by norm_num, le_rfl⟩ hx (right_mem_Icc.mpr hW)
    (.inl ⟨ht.2, hr⟩) (by linarith only [he, h₂, p.W_ge]) (by linarith only [he, h₁, p.W_ge]) hb
  rw [arcCost_comm, arcCost_ordered X hl.le, arcCost_comm X t,
    arcCost_ordered X (hl.le.trans ht.1)] at h₃
  rw [arcCost_ordered X hr.le, arcCost_ordered X (ht.2.trans hr.le)] at h₄
  linarith only [h₃, h₄]

theorem PortalGuards.upper_pins (h : PortalGuards X X₁ Y W z H ε ζ Λ θ) :
    rationalCost Y (-4) 4 z z ≤ -(2 * H) + 12 * (Λ * H) := by
  have he := h.left.price
  have hf := h.right.price
  norm_num at he hf
  have hl := (h.right.mono.price (by norm_num : (-4 : ℚ) < -3) z z).trans he
  have hm := (h.price (by norm_num : (-3 : ℚ) < 3) z z).trans
    (h.reg.center_cost h.scale (by norm_num) (by norm_num) (by norm_num))
  have ht := rationalCost_three h.right.new.1 (by norm_num : (-4 : ℚ) < -3)
    (by norm_num : (-3 : ℚ) < 3) (by norm_num : (3 : ℚ) < 4) z z z z
  linarith only [ht, hl, hm, hf]

theorem PortalGuards.lower_pins (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hZ : PortalLowering Y Z (-1/2) z H ε ζ Λ) :
    rationalCost Z (-4) 4 z z ≤ -(3 * H) + 24 * (Λ * H) := by
  have he := h.left.price
  have hf := h.right.price
  have hg := hZ.price
  norm_num at he hf hg
  have hl := (hZ.mono.price (by norm_num : (-4 : ℚ) < -3) z z).trans
    ((h.right.mono.price (by norm_num) z z).trans he)
  have hr := (hZ.mono.price (by norm_num : (3 : ℚ) < 4) z z).trans hf
  have hu := (hZ.mono.price (by norm_num : (-3 : ℚ) < -1/2) z z).trans
    ((h.price (by norm_num) z z).trans (h.reg.center_cost h.scale
      (by norm_num) (by norm_num) (by norm_num)))
  have hv := (hZ.mono.price (by norm_num : (1/2 : ℚ) < 3) z z).trans
    ((h.price (by norm_num) z z).trans (h.reg.center_cost h.scale
      (by norm_num) (by norm_num) (by norm_num)))
  have hm := rationalCost_three hZ.new.1 (by norm_num : (-3 : ℚ) < -1/2)
    (by norm_num : (-1/2 : ℚ) < 1/2) (by norm_num : (1/2 : ℚ) < 3) z z z z
  have ht := rationalCost_three hZ.new.1 (by norm_num : (-4 : ℚ) < -3)
    (by norm_num : (-3 : ℚ) < 3) (by norm_num : (3 : ℚ) < 4) z z z z
  linarith only [ht, hl, hr, hm, hu, hv, hg]

private theorem portal_route (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hZ : RegularField Z) (hle : FieldLe Z X) {k : ℝ}
    (hpin : rationalCost Z (-4) 4 z z ≤ -(k * H) + 24 * (Λ * H))
    (ht : t ∈ Icc (-4 : ℚ) 4) (hx : dist x z ≤ 2 * √(Λ * H))
    (hab : dist a b ≤ (W : ℝ))
    (hc : rationalCost X (-W) t a x + rationalCost X t W x b ≤
      rationalCost X (-W) W a b + 6 * H) :
    rationalCost Z (-W) W a b + (k - ε / 10) * H ≤
      rationalCost X (-W) t a x + rationalCost X t W x b := by
  obtain ⟨ha, hb⟩ := h.reg.visit_bound h.scale ht hx hc hab
  have hs := h.reg.approach h.scale h.left.old.1 ht hx ha hb
  have hl : -W < (-4 : ℚ) := by linarith only [h.scale.W_rat]
  have hr : (4 : ℚ) < W := by linarith only [h.scale.W_rat]
  have h₀ := rationalCost_three hZ.1 hl (by norm_num) hr a b z z
  linarith only [h₀, hpin, hs, hle.price hl a z, hle.price hr z b,
    h.scale.eps_bound, h.scale.pos]

theorem PortalGuards.activate (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hab : dist a b ≤ (W : ℝ) / 10) (hx : dist x z ≤ √(Λ * H))
    (hc : rationalCost X (-W) 0 a x + rationalCost X 0 W x b ≤ rationalCost X (-W) W a b) :
    (2 - ε / 10) * H ≤ rationalCost X (-W) W a b - rationalCost Y (-W) W a b := by
  have hm : FieldLe Y X := fun i v => (h.right.mono i v).trans (h.left.mono i v)
  have hh := portal_route h h.right.new hm (k := 2)
    (by linarith only [h.upper_pins, h.scale.pos]) (t := 0) (x := x) (a := a) (b := b)
    ⟨by norm_num, by norm_num⟩ (by linarith only [hx, Real.sqrt_nonneg (Λ * H)])
    (by linarith only [hab, h.scale.W_pos]) (by linarith only [hc, h.scale.H_pos])
  linarith only [hh, hc]

theorem PortalGuards.triple (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hZ : PortalLowering Y Z (-1/2) z H ε ζ Λ) (ht : t ∈ Icc (-4 : ℚ) 4)
    (hx : dist x z ≤ 2 * √(Λ * H)) (hab : dist a b ≤ (W : ℝ))
    (hc : rationalCost X (-W) t a x + rationalCost X t W x b ≤
      rationalCost X (-W) W a b + 6 * H) :
    rationalCost Z (-W) W a b + (3 - ε / 10) * H ≤
      rationalCost X (-W) t a x + rationalCost X t W x b :=
  portal_route h hZ.new
    (fun i v => (hZ.mono i v).trans ((h.right.mono i v).trans (h.left.mono i v)))
    (h.lower_pins hZ) ht hx hab hc

theorem PortalGuards.gain (h : PortalGuards X X₁ Y W z H ε ζ Λ θ)
    (hZ : PortalLowering Y Z (-1/2) z H ε ζ Λ) (hab : dist a b ≤ (W : ℝ) / 10)
    (hc : (2 - ε / 10) * H ≤ rationalCost X (-W) W a b - rationalCost Y (-W) W a b) :
    1 ≤ rationalCost Y (-W) W a b - rationalCost Z (-W) W a b := by
  obtain ⟨w, _, _, _, _, _, l, hl, hx, hp⟩ := h.active_path hc
  have he := h.price (show -W < W by linarith only [h.scale.W_rat]) a b
  have hh := h.triple hZ (a := a) (b := b) (t := l)
    ⟨hl.1, by linarith only [hl.2]⟩ hx (by linarith only [hab, h.scale.W_pos])
    (by linarith only [hp, he, h.scale.loss_le, h.scale.H_pos])
  unfold portalLoss at hp
  have hε := mul_le_of_le_one_left h.scale.H_pos.le h.scale.eps_le
  linarith only [hh, hp, h.scale.tiny, h.scale.height, hε]

end FPP3
