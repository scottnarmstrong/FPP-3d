module

public import FPP3.Portal.Capture
import FPP3.Braids.MeetingTransfer
import Mathlib.Tactic.Linarith

/-!
# Comparing prices at a meeting

A meeting belongs to both closed track graphs. The rational cuts used on
the two trajectories may differ. The price modulus controls their effect
on either exterior chord with the opposite endpoint fixed.
-/

public section

open Set Metric

namespace FPP3

variable {X : RationalField} {W l r : ℚ} {w w' : RationalTrajectory} {δ : ℝ}

private theorem portal_contact (hX : RegularField X) (hW : 1000000 ≤ W)
    (hl : -4 ≤ l) (hr : r ≤ 4) (hm : (trackGraph l r w ∩ trackGraph l r w').Nonempty)
    (R : ℝ) (hδ : 0 < δ) :
    ∃ s ∈ Icc l r, ∃ t ∈ Icc l r, ∀ y : BraidSpace, ‖y‖ ≤ R →
      |rationalCost X (-W) t y (w' t) - rationalCost X (-W) s y (w s)| ≤ δ ∧
      |rationalCost X t W (w' t) y - rationalCost X s W (w s) y| ≤ δ := by
  obtain ⟨⟨u, x⟩, hu, hu'⟩ := hm
  let B := max R (‖x‖ + 1)
  obtain ⟨η, hη, hm⟩ := rational_modulus hX.2.1 hX.1 (hX.2.2 (-W) W) B zero_lt_one hδ
  obtain ⟨s, hs, hs₁, hs₂, hs₃⟩ := trackGraph_near hu hη
  obtain ⟨t, ht, ht₁, ht₂, ht₃⟩ := trackGraph_near hu' hη
  have hst : |(s : ℝ) - t| ≤ η := by
    obtain ⟨ha, hb⟩ := abs_le.mp hs₁
    obtain ⟨hc, hd⟩ := abs_le.mp ht₁
    rw [abs_le]
    constructor <;> linarith only [ha, hb, hc, hd]
  have hw : dist (w s) (w' t) ≤ η := by
    rw [dist_comm] at hs₂
    linarith only [hs₂, ht₂, dist_triangle (w s) x (w' t)]
  have hs' : ‖w s‖ ≤ B := hs₃.trans (le_max_right _ _)
  have ht' : ‖w' t‖ ≤ B := ht₃.trans (le_max_right _ _)
  have h₁ : ∀ i ∈ Icc l r, 1 ≤ (i : ℝ) - (-W : ℚ) := by
    intro i hi
    exact_mod_cast (show 1 ≤ i - -W by linarith only [hW, hl, hi.1])
  have h₂ : ∀ i ∈ Icc l r, 1 ≤ (W : ℝ) - i := by
    intro i hi
    exact_mod_cast (show 1 ≤ W - i by linarith only [hW, hr, hi.2])
  refine ⟨s, hs, t, ht, ?_⟩
  intro y hy
  have hy' : ‖y‖ ≤ B := hy.trans (le_max_left _ _)
  constructor
  · exact hm _ _ _ _ le_rfl (by linarith only [hW, hr, hs.2]) (h₁ s hs)
      le_rfl (by linarith only [hW, hr, ht.2]) (h₁ t ht) _ _ _ _ hy' hs' hy' ht'
      (by simpa using hη.le) hst (by simpa using hη.le) hw
  exact hm _ _ _ _ (by linarith only [hW, hl, hs.1]) le_rfl (h₂ s hs)
    (by linarith only [hW, hl, ht.1]) le_rfl (h₂ t ht) _ _ _ _ hs' hy' ht' hy'
    hst (by simpa using hη.le) hw (by simpa using hη.le)

theorem portal_left_contact (hX : RegularField X) (hW : 1000000 ≤ W)
    (hm : (trackGraph (-4) (-3) w ∩ trackGraph (-4) (-3) w').Nonempty)
    (a a' : BraidSpace) (hδ : 0 < δ) :
    ∃ s ∈ Icc (-4 : ℚ) (-3), ∃ t ∈ Icc (-4 : ℚ) (-3),
      rationalCost X (-W) t a (w' t) ≤ rationalCost X (-W) s a (w s) + δ ∧
      rationalCost X (-W) s a' (w s) ≤ rationalCost X (-W) t a' (w' t) + δ := by
  obtain ⟨s, hs, t, ht, hp⟩ := portal_contact hX hW le_rfl (by norm_num) hm
    (max ‖a‖ ‖a'‖) hδ
  refine ⟨s, hs, t, ht, ?_, ?_⟩
  · linarith only [(abs_le.mp (hp a (le_max_left _ _)).1).2]
  linarith only [(abs_le.mp (hp a' (le_max_right _ _)).1).1]

theorem portal_right_contact (hX : RegularField X) (hW : 1000000 ≤ W)
    (hm : (trackGraph 3 4 w ∩ trackGraph 3 4 w').Nonempty)
    (b b' : BraidSpace) (hδ : 0 < δ) :
    ∃ s ∈ Icc (3 : ℚ) 4, ∃ t ∈ Icc (3 : ℚ) 4,
      rationalCost X t W (w' t) b ≤ rationalCost X s W (w s) b + δ ∧
      rationalCost X s W (w s) b' ≤ rationalCost X t W (w' t) b' + δ := by
  obtain ⟨s, hs, t, ht, hp⟩ := portal_contact hX hW (by norm_num) le_rfl hm
    (max ‖b‖ ‖b'‖) hδ
  refine ⟨s, hs, t, ht, ?_, ?_⟩
  · linarith only [(abs_le.mp (hp b (le_max_left _ _)).2).2]
  linarith only [(abs_le.mp (hp b' (le_max_right _ _)).2).1]

end FPP3
