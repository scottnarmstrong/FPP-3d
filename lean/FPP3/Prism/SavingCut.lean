module

public import FPP3.Prism.SavingPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rounding and displacement errors at the cut

The same estimates cover the larger coordinatewise displacement
needed for a redraw and the smaller displacement in the contact
inequality.
-/

@[expose] public section

open Real

namespace FPP3

variable {a b c s n r B L p D H I A β Q : ℝ}

noncomputable def cutCoefficient (D H I c : ℝ) : ℝ :=
  12 * D * H * I * (8 * coneSlope c + 1)

theorem observation_cost_small {C : ℝ} (hC' : C ≤ L)
    (hL : 1 ≤ L) (hB : L ≤ B) (hp : √p ≤ 1 / B ^ 500) :
    C * √p * L * B ^ 5 ≤ 1 / L ^ 90 := by
  have hB' := hL.trans hB
  have hb := zero_lt_one.trans_le hB'
  have hl := zero_lt_one.trans_le hL
  refine (mul_le_mul_of_nonneg_right (mul_le_mul
    (mul_le_mul (hC'.trans hB) hp (sqrt_nonneg _) hb.le) hB hl.le
    (by positivity)) (pow_pos hb 5).le).trans ?_
  refine le_trans ?_ (reciprocal_power_mono hL hB (show 90 ≤ 90 by decide))
  rw [mul_one_div,div_mul_eq_mul_div,div_mul_eq_mul_div,
    div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  rw [← sq,← pow_add,← pow_add]
  exact pow_le_pow_right₀ hB' (by decide)

theorem cut_displacement_small (hD : 0 ≤ D) (hH : 0 ≤ H) (hI : 0 ≤ I)
    (hc : 0 < c) (hC : cutCoefficient D H I c ≤ L) (hc' : 12 / c ≤ L)
    (hL : 1 ≤ L) (hB : L ≤ B) (hp : √p ≤ 1 / B ^ 500)
    {η : ℝ} (hη : η ≤ 3 * √p * L) :
    drawError D H I p L η * (2 * (coneSlope c * (2 + 2 * B ^ 5)) +
      max (B ^ 5) (2 / c)) ≤ 1 / L ^ 90 := by
  have hl := zero_lt_one.trans_le hL
  have hB' := hL.trans hB
  have hw := one_le_pow₀ (n := 5) hB'
  have hc₀ : 0 ≤ coneSlope c := by linarith only [coneSlope_lower hc]
  have hm := (div_le_div_of_nonneg_right (by norm_num : (2 : ℝ) ≤ 12) hc.le).trans
    (hc'.trans (hB.trans (le_self_pow₀ hB' (show 5 ≠ 0 by decide))))
  rw [max_eq_left hm]
  have hh : drawError D H I p L η ≤ 12 * D * H * I * √p * L := by
    have hh := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hη (mul_nonneg hH hI)) hD
    unfold drawError
    linarith only [hh]
  have hk : 2 * (coneSlope c * (2 + 2 * B ^ 5)) + B ^ 5 ≤
      (8 * coneSlope c + 1) * B ^ 5 := by
    linarith only [mul_le_mul_of_nonneg_left hw hc₀]
  refine (mul_le_mul hh hk (by positivity) (by positivity)).trans ?_
  refine le_trans ?_ (observation_cost_small hC hL hB hp)
  unfold cutCoefficient
  exact le_of_eq (by ring)

theorem cut_price_small (hD : 0 ≤ D) (hH : 0 ≤ H) (hI : 0 ≤ I)
    (hc : 0 < c) (hC : cutCoefficient D H I c ≤ L) (hc' : 12 / c ≤ L)
    (hL : 100 ≤ L) (hB : L ≤ B) (hn : B ^ 1100 ≤ n) (hb : 4*b + 3 ≤ L)
    (hp : √p ≤ 1 / B ^ 500) {η : ℝ} (hη : η ≤ 3 * √p * L) :
    cutError b c (B ^ 5) (1/n) (1/L ^ 100) (drawError D H I p L η) ≤ 2 / L ^ 90 := by
  have hm := mesh_cost_small hL hB hn hb
  have hh := cut_displacement_small hD hH hI hc hC hc' (by linarith) hB hp hη
  unfold cutError
  refine (add_le_add hm hh).trans_eq ?_
  rw [← add_div,one_add_one_eq_two]

theorem saturation_cost_small (hD : 0 ≤ D) (hH : 0 ≤ H) (hI : 0 ≤ I)
    (hc : 0 < c) (hC : cutCoefficient D H I c ≤ L) (hc' : 12 / c ≤ L)
    (hL : 100 ≤ L) (hB : L ≤ B) (hp : √p ≤ 1 / B ^ 500)
    {v : ℝ} (hv : v ≤ 1) :
    v + D * (3 * √p * L * (H * I)) * max (B ^ 5) (12 / c) ≤ B ^ 1100 / 20 := by
  have hL' : 1 ≤ L := by linarith
  have hB' := hL'.trans hB
  have hm := hc'.trans (hB.trans (le_self_pow₀ hB' (show 5 ≠ 0 by decide)))
  have ht := coneSlope_lower hc
  have hu : 3 * D * H * I ≤ L := by
    refine le_trans ?_ hC
    unfold cutCoefficient
    linarith only [mul_le_mul_of_nonneg_left ht (show 0 ≤ D*H*I by positivity),
      show 0 ≤ D*H*I by positivity]
  have hh := observation_cost_small hu hL' hB hp
  have he := hh.trans (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hL'))
  rw [div_one] at he
  rw [max_eq_left hm]
  have hQ := hL.trans (hB.trans (le_self_pow₀ hB' (show 1100 ≠ 0 by decide)))
  linarith only [hQ,hv,he]

end FPP3
