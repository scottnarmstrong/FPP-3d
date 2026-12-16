module

public import FPP3.Braids.MarkCenter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A trimmed lattice with uniform local counts

The spacing is two. Translating labels by the label nearest the center of
a ball gives a count depending only on the radius of that ball.
-/

@[expose] public section

open Metric

namespace FPP3

variable {L R : ℝ}

noncomputable def markCenters (R : ℝ) : Finset BraidSpace := by
  classical
  exact (siteLabels 2 (R / 2)).image (labelPosition 2)

theorem mem_markCenters {z : BraidSpace} :
    z ∈ markCenters R ↔ dist z 0 ≤ R ∧ ∃ k, labelPosition 2 k = z := by
  classical
  rw [markCenters, Finset.mem_image, dist_zero_right]
  simp only [siteLabels_spec (by norm_num : (0 : ℝ) < 2), mul_div_cancel₀ _ (two_ne_zero : (2 : ℝ) ≠ 0)]
  constructor
  · rintro ⟨k, hk, rfl⟩
    exact ⟨hk, k, rfl⟩
  rintro ⟨hz, k, rfl⟩
  exact ⟨k, hz, rfl⟩

theorem markCenters_zero (hR : 0 ≤ R) : 0 ∈ markCenters R :=
  mem_markCenters.mpr ⟨(dist_self _).trans_le hR, 0, labelPosition_zero 2⟩

theorem markCenters_cover (x : BraidSpace) (hx : dist x 0 ≤ R) :
    ∃ z ∈ markCenters (R + 2), dist x z ≤ 2 := by
  have hd := siteLabel_dist (by norm_num : (0 : ℝ) < 2) x
  refine ⟨_, mem_markCenters.mpr ⟨?_, _, rfl⟩, hd⟩
  rw [dist_comm] at hd
  exact (dist_triangle _ x _).trans ((add_le_add hd hx).trans_eq (add_comm _ _))

private theorem mark_site_count (hL : 0 ≤ L) :
    ((siteLabels 2 (L / 2)).card : ℝ) ≤ (L + 5)^2 := by
  refine (siteLabels_card _ _).trans (pow_le_pow_left₀ (by positivity) ?_ 2)
  have hc := Nat.ceil_lt_add_one (show 0 ≤ 2 * (L / 2) / 2 by positivity)
  linarith only [hc]

theorem markCenters_card (hR : 0 ≤ R) : ((markCenters R).card : ℝ) ≤ (R + 5)^2 := by
  classical
  refine le_trans ?_ (mark_site_count hR)
  rw [markCenters]
  exact_mod_cast Finset.card_image_le

theorem markCenters_neighbors (R : ℝ) (z : BraidSpace) (hL : 1 ≤ L) :
    (((markCenters R).filter (fun y => dist z y ≤ L)).card : ℝ) ≤ (10 * L)^2 := by
  classical
  let f := fun k : BraidLabel => labelPosition 2 (k + siteLabel 2 z)
  have hh : (markCenters R).filter (fun y => dist z y ≤ L) ⊆
      (siteLabels 2 ((L + 2) / 2)).image f := by
    intro y hy
    obtain ⟨hy, hd⟩ := Finset.mem_filter.mp hy
    obtain ⟨_, k, rfl⟩ := mem_markCenters.mp hy
    refine Finset.mem_image.mpr ⟨k - siteLabel 2 z, ?_, by simp [f]⟩
    rw [siteLabels_spec (by norm_num : (0 : ℝ) < 2), labelPosition_sub, ← dist_eq_norm,
      mul_div_cancel₀ _ (two_ne_zero : (2 : ℝ) ≠ 0)]
    rw [dist_comm] at hd
    exact (dist_triangle _ z _).trans (add_le_add hd (siteLabel_dist (by norm_num) z))
  have hl : 0 ≤ L + 2 := by linarith only [hL]
  refine le_trans ?_ ((mark_site_count hl).trans (pow_le_pow_left₀ (by positivity) ?_ 2))
  · exact_mod_cast (Finset.card_le_card hh).trans Finset.card_image_le
  linarith only [hL]

end FPP3
