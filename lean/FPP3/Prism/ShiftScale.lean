module

public import FPP3.Prism.ScaleError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Both plane shifts fit the scale tolerance
-/

public section

open Real Finset Set IsotropicVariance IsotropicVariance.Paper
namespace FPP3

variable {n B r h x S β : ℝ} {k j J : ℕ}

theorem small_plane_shift (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B) (hBn : B^11000 ≤ n)
    (hn' : 100 ≤ n) (hr : 0 ≤ r) (hr' : r^2 ≤ n) (hh : h ≤ 4*r)
    (hs : 1/log n^6 ≤ S) :
    h/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2) ∧
      (h*priceRange (B^1100) (1/n^100)/((planeIndices n).card:ℝ))/S ≤ (1/((scaleCount n):ℝ)^2) := by
  have hl : 1 ≤ log n := by linarith
  have hb := hl.trans hB
  have hp := zero_lt_one.trans_le hl
  have hb' : 4 ≤ B := by linarith
  have he : 4 ≤ B^1110 := hb'.trans (le_self_pow₀ hb (by decide))
  have hd : 0 < 1/n^100 := by positivity
  have hd' : 1/n^100 ≤ 1 :=
    (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ (by linarith : 1 ≤ n))).trans_eq one_div_one
  have hq : 0 < B^1100 := pow_pos (zero_lt_one.trans_le hb) _
  have hu := priceRange_nonneg hq hd hd'
  have hb'' : 4 * priceRange (B^1100) (1/n^100) ≤ B^1110 :=
    (mul_le_mul_of_nonneg_left (budget_price_range hn hL hB) (by norm_num : (0:ℝ) ≤ 4)).trans
      (absorb_power hb hb' (by decide))
  constructor
  · have hh' : h ≤ r*4 := by rwa [mul_comm]
    refine le_trans (div_le_div_of_nonneg_right hh' (Nat.cast_nonneg _))
      ((plane_loss hn' hL hB hBn hr hr' he).trans ?_)
    exact (reciprocal_power_mono hl le_rfl (by decide : 40 ≤ 100)).trans
      (small_scale_error hn hL le_rfl)
  refine normalized_scale_error hn hL ?_ hs
  have hh' : h*priceRange (B^1100) (1/n^100) ≤ r*(4*priceRange (B^1100) (1/n^100)) := by
    rw [← mul_assoc,mul_comm r]
    exact mul_le_mul_of_nonneg_right hh hu
  refine le_trans (div_le_div_of_nonneg_right hh' (Nat.cast_nonneg _))
    ((plane_loss hn' hL hB hBn hr hr' hb'').trans ?_)
  exact (reciprocal_power_mono hl le_rfl (by decide : 90 ≤ 100)).trans
    (div_le_div_of_nonneg_right (by norm_num) (by positivity))

theorem shifted_plane_mem (hn : 500 ≤ n) (hr' : r^2 ≤ n)
    (hh : 0 ≤ h) (hh' : h ≤ 4*r) {i : ℕ} (hi : i ∈ planeIndices n) :
    (planeStart n+i)-h ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2))) := by
  obtain ⟨hl,hu,_⟩ := plane_mem (by linarith : 100 ≤ n) i hi
  have he : 12*r ≤ n := by
    nlinarith only [hr',hn,sq_nonneg (r-12)]
  rw [Pt.lon_smul,Pt.lon_e₁,mul_one]
  exact ⟨by linarith only [he,hl,hh'],by linarith only [hu,hh,hn]⟩

end FPP3
