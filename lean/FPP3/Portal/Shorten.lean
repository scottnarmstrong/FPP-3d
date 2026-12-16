module

public import FPP3.Portal.Midpoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Shortening a chord in the old field

We can redirect the end near the pin to its center and lose up to eight
units of time for a cost at most `10^7 Λ H`. Bisect the chord until its
duration lies in `[16,32]`, then pay for a direct connection.
-/

public section

open Real Set Metric

namespace FPP3

variable {X : RationalField} {W s t u : ℚ} {H ε ζ Λ θ : ℝ} {x y z : BraidSpace}

theorem portal_in_block (p : PortalScale W H ε ζ Λ θ) (hs : s ∈ Icc (-4 : ℚ) 4) :
    s ∈ Icc (-W) W :=
  ⟨by linarith only [p.W_rat, hs.1], by linarith only [p.W_rat, hs.2]⟩

private theorem portal_short_duration (hs : s ∈ Icc (-4 : ℚ) 4) (hu : u ∈ Icc (-4 : ℚ) 4) :
    arcDuration s u ≤ 8 := by
  have hs₁ : (-4 : ℝ) ≤ s := by exact_mod_cast hs.1
  have hs₂ : (s : ℝ) ≤ 4 := by exact_mod_cast hs.2
  have hu₁ : (-4 : ℝ) ≤ u := by exact_mod_cast hu.1
  have hu₂ : (u : ℝ) ≤ 4 := by exact_mod_cast hu.2
  exact abs_le.mpr ⟨by linarith only [hs₂, hu₁], by linarith only [hs₁, hu₂]⟩

private theorem portal_shorten_base (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hs : s ∈ Icc (-4 : ℚ) 4) (hu : u ∈ Icc (-4 : ℚ) 4) (ht : t ∈ Icc (-W) W)
    (hd : 16 ≤ arcDuration s t) (hd' : arcDuration s t ≤ 32)
    (hx : dist x z ≤ 2 * √(Λ * H)) (hxy : dist x y ≤ portalMotion (Λ * H) (arcDuration s t)) :
    arcCost X u t z y ≤ arcCost X s t x y + 10^7 * (Λ * H) := by
  have h₁ := portal_short_duration hs hu
  have h₂ : 8 ≤ arcDuration u t := by linarith only [h₁, hd, arcDuration_triangle s t u]
  have h₃ : arcDuration u t ≤ 2 * 25 := by
    linarith only [portal_short_duration hu hs, hd', arcDuration_triangle u t s]
  have hut : u ≠ t := by rintro rfl; rw [arcDuration_self] at h₂; norm_num at h₂
  have hst : s ≠ t := by rintro rfl; rw [arcDuration_self] at hd; norm_num at hd
  have hxy' := hxy.trans (portal_motion_end p.unit (arcDuration_nonneg s t) hd')
  have hy : dist z y ≤ 2002 * √(Λ * H) := by
    have hh := dist_triangle z x y
    rw [dist_comm z x] at hh
    linarith only [hh, hx, hxy']
  have hy' : dist y z ≤ (W : ℝ)^2 := by
    rw [dist_comm]
    linarith only [hy, p.radius, p.large, p.W_sq, p.H_pos]
  have hx' : dist x z ≤ (W : ℝ)^2 := by linarith only [p.visit_width hx, sq_nonneg (W : ℝ)]
  have he := (abs_le.mp (h.local_arc p (portal_in_block p hs) ht hst
    (by norm_num : (1 : ℝ) ≤ 25) (by linarith only [hd']) hx' hy')).1
  have hf := (abs_le.mp (h.local_arc p (portal_in_block p hu) ht hut
    (by norm_num : (1 : ℝ) ≤ 25) h₃ (by rw [dist_self]; exact sq_nonneg _) hy')).2
  rw [arcError, show (25 : ℝ) = 5^2 by norm_num, Real.sqrt_sq (by norm_num)] at he hf
  have hsq := pow_le_pow_left₀ dist_nonneg hy 2
  rw [mul_pow, Real.sq_sqrt p.pos.le] at hsq
  have hp := p.pos
  have hk : kinetic (arcDuration u t) z y ≤ 5000000 * (Λ * H) := by
    have hu' : 0 < arcDuration u t := by linarith only [h₂]
    apply (div_le_iff₀ (by positivity : 0 < 2 * arcDuration u t)).mpr
    linarith only [hsq, mul_le_mul_of_nonneg_left h₂ hp.le, hp]
  linarith only [he, hf, hk, hp, kinetic_duration_nonneg s t x y]

private theorem portal_halve (hs : s ∈ Icc (-4 : ℚ) 4) (hu : u ∈ Icc (-4 : ℚ) 4)
    (ho : s ≤ u ∧ u < t ∨ t < u ∧ u ≤ s) (hd : 32 < arcDuration s t) :
    let l := (s + t) / 2
    (s < l ∧ l < t ∨ t < l ∧ l < s) ∧
    (s ≤ u ∧ u < l ∨ l < u ∧ u ≤ s) ∧
    (u < l ∧ l < t ∨ t < l ∧ l < u) ∧
    arcDuration s l = arcDuration s t / 2 ∧ arcDuration l t = arcDuration s t / 2 := by
  dsimp only
  rcases ho with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · have hst := ha.trans_lt hb
    rw [arcDuration_ordered hst.le] at hd
    have ht : 32 < t - s := by exact_mod_cast hd
    have h₁ : u < (s + t) / 2 := by linarith only [hs.1, hu.2, ht]
    have h₂ : (s + t) / 2 < t := by linarith only [ht]
    have h₃ := ha.trans_lt h₁
    refine ⟨.inl ⟨h₃, h₂⟩, .inl ⟨ha, h₁⟩, .inl ⟨h₁, h₂⟩, ?_, ?_⟩
    · rw [arcDuration_ordered h₃.le, arcDuration_ordered hst.le]
      push_cast
      ring
    rw [arcDuration_ordered h₂.le, arcDuration_ordered hst.le]
    push_cast
    ring
  have hts := ha.trans_le hb
  rw [arcDuration_comm, arcDuration_ordered hts.le] at hd
  have ht : 32 < s - t := by exact_mod_cast hd
  have h₁ : (s + t) / 2 < u := by linarith only [hs.2, hu.1, ht]
  have h₂ : t < (s + t) / 2 := by linarith only [ht]
  have h₃ := h₁.trans_le hb
  refine ⟨.inr ⟨h₂, h₃⟩, .inr ⟨h₁, hb⟩, .inr ⟨h₂, h₁⟩, ?_, ?_⟩
  · rw [arcDuration_comm, arcDuration_ordered h₃.le, arcDuration_comm s t, arcDuration_ordered hts.le]
    push_cast
    ring
  rw [arcDuration_comm, arcDuration_ordered h₂.le, arcDuration_comm s t, arcDuration_ordered hts.le]
  push_cast
  ring

private theorem portal_shorten_bounded (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hX : RationalComposes X)
    (hs : s ∈ Icc (-4 : ℚ) 4) (hu : u ∈ Icc (-4 : ℚ) 4) (hx : dist x z ≤ 2 * √(Λ * H))
    (ht : t ∈ Icc (-W) W) (ho : s ≤ u ∧ u < t ∨ t < u ∧ u ≤ s)
    (hd : 16 ≤ arcDuration s t) (hd' : arcDuration s t ≤ 2 * W)
    (hxy : dist x y ≤ portalMotion (Λ * H) (arcDuration s t))
    (n : ℕ) (hn : arcDuration s t ≤ 2^n * 32) :
    arcCost X u t z y ≤ arcCost X s t x y + 10^7 * (Λ * H) := by
  induction n generalizing t y with
  | zero =>
    rw [pow_zero, one_mul] at hn
    exact portal_shorten_base h p hs hu ht hd hn hx hxy
  | succ n ih =>
    rcases le_or_gt (arcDuration s t) 32 with hs' | hs'
    · exact portal_shorten_base h p hs hu ht hd hs' hx hxy
    let l := (s + t) / 2
    obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := portal_halve hs hu ho hs'
    have h₀ := portal_in_block p hs
    have hl : l ∈ Icc (-W) W := by
      unfold l
      constructor <;> linarith only [ht.1, ht.2, h₀.1, h₀.2]
    obtain ⟨m, hm⟩ := (portal_arc_split hX h₁ x y).2
    have h₆ : arcDuration s t = 2 * (arcDuration s t / 2) := by ring
    have hv := h.midpoint p h₀ hl ht h₁ (by linarith only [hd]) (by linarith only [hd'])
      h₄ h₅ h₆ hx (by rwa [← h₆]) hm
    have hv' : dist x m ≤ portalMotion (Λ * H) (arcDuration s l) := by rwa [h₄]
    rw [pow_succ] at hn
    have he := ih hl h₂ (by linarith only [h₄, hs']) (by linarith only [h₄, hd', hd])
      hv' (by linarith only [h₄, hn])
    have hf := (portal_arc_split hX h₃ z y).1 m
    linarith only [hf, he, hm]

theorem PortalRegular.shorten (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hX : RationalComposes X)
    (hs : s ∈ Icc (-4 : ℚ) 4) (hu : u ∈ Icc (-4 : ℚ) 4) (hx : dist x z ≤ 2 * √(Λ * H))
    (ht : t ∈ Icc (-W) W) (ho : s ≤ u ∧ u < t ∨ t < u ∧ u ≤ s)
    (hd : (W : ℝ) / 2 ≤ arcDuration s t) (hd' : arcDuration s t ≤ 2 * W)
    (hy : dist y z ≤ 2 * (W : ℝ)) :
    arcCost X u t z y ≤ arcCost X s t x y + 10^7 * (Λ * H) := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (arcDuration s t) (show (1 : ℝ) < 2 by norm_num)
  refine portal_shorten_bounded h p hX hs hu hx ht ho (by linarith only [p.W_ge, hd]) hd' ?_ n
    (hn.le.trans (le_mul_of_one_le_right (by positivity) (by norm_num)))
  have hh := dist_triangle x z y
  rw [dist_comm z y] at hh
  unfold portalMotion
  linarith only [hh, hx, hy, p.radius, p.large, p.H_pos, hd,
    Real.sqrt_nonneg (Λ * H * arcDuration s t * √(arcDuration s t))]

end FPP3
