module

public import FPP3.Marks.Grid
public import FPP3.Slots.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting time and spatial labels

The radius bound controls the number of spatial marks. The labels also
include one of the block indices, so the scale estimate uses the product
of the two counts.
-/

public section

open MeasureTheory Set Real

namespace FPP3

variable {W M Q n : ℕ} {R : ℝ} {Z : Finset BraidSpace}

private theorem scale_center_bound {q m t r : ℝ} (hq : 100 ≤ q) (hm : 1 ≤ m) (ht : 1 ≤ t)
    (hr₀ : -r ≤ q + 2) (hr : r ≤ q * √(m * t)) :
    (20 * r) ^ 2 ≤ q ^ 4 * (m * t) := by
  have hh : 1 ≤ √(m * t) := Real.one_le_sqrt.mpr (one_le_mul_of_one_le_of_one_le hm ht)
  have he : q ≤ q * √(m * t) := le_mul_of_one_le_right (by positivity) hh
  have ha : |r| ≤ 3 * (q * √(m * t)) := abs_le.mpr
    ⟨by linarith only [hr₀,he,hq], by linarith only [hr,he,hq]⟩
  have hq₂ : 3600 ≤ q ^ 2 :=
    (show (3600 : ℝ) ≤ 100 ^ 2 by norm_num).trans (pow_le_pow_left₀ (by norm_num) hq _)
  calc
    (20 * r) ^ 2 = (20 * |r|) ^ 2 := by rw [mul_pow,mul_pow,sq_abs]
    _ ≤ (20 * (3 * (q * √(m * t)))) ^ 2 := by gcongr
    _ = 3600 * (q ^ 2 * (m * t)) := by
      rw [mul_pow,mul_pow,mul_pow,Real.sq_sqrt (by positivity)]
      ring
    _ ≤ q ^ 2 * (q ^ 2 * (m * t)) := mul_le_mul_of_nonneg_right hq₂ (by positivity)
    _ = q ^ 4 * (m * t) := by ring

theorem MarkGrid.label_count (A : MarkGrid W R) (hQ : 100 ≤ Q) (hW : W ≤ Q) (hM : 1 ≤ M)
    (hr : R ≤ (Q : ℝ) * √((M : ℝ) * 2 ^ n)) (hZ : Z ⊆ A.centers) :
    (Fintype.card (Fin M × ↥Z) : ℝ) ≤ (Q : ℝ) ^ 4 * (M : ℝ) ^ 2 * 2 ^ n := by
  have hl := A.radius 0 A.zero
  rw [dist_self] at hl
  have hw : (W : ℝ) ≤ Q := by exact_mod_cast hW
  have hz : (Z.card : ℝ) ≤ A.centers.card := by exact_mod_cast Finset.card_le_card hZ
  have hc := scale_center_bound (by exact_mod_cast hQ) (by exact_mod_cast hM)
    (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n := n)) (by linarith only [hl, hw]) hr
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_coe, Nat.cast_mul]
  exact (mul_le_mul_of_nonneg_left (hz.trans (A.card.trans hc)) (Nat.cast_nonneg M)).trans_eq
    (by ring)

theorem MarkGrid.sub_neighbors (A : MarkGrid W R) (hZ : Z ⊆ A.centers)
    (z : BraidSpace) (L : ℝ) (hL : 1 ≤ L) :
    ((Z.filter (fun y => dist z y ≤ L)).card : ℝ) ≤ (10 * L) ^ 2 := by
  refine le_trans ?_ (A.neighbors z L hL)
  exact_mod_cast Finset.card_le_card (Finset.filter_subset_filter _ hZ)

end FPP3
