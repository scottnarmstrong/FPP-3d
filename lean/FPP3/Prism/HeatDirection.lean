module

public import FPP3.Prism.NormalWeightedSquare
public import FPP3.Prism.HeatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The heat derivative along a Gaussian linear form
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

theorem heatAverage_direction_sq (ht : 0 ≤ t) (ht' : t < 1) (F : (ι → ℝ) → ℝ) (z v : ι → ℝ) :
    (√t * ∑ i, heatSlope t F z i * v i)^2 ≤ (∑ i, v i^2) * heatEnergy Finset.univ t F z := by
  rw [mul_pow,sq_sqrt ht,mul_comm (∑ i, v i^2)]
  exact (mul_le_of_le_one_left (sq_nonneg _) ht'.le).trans (Finset.sum_mul_sq_le_sq_mul_sq _ _ _)

theorem heatAverage_direction_bound (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1) (z v : ι → ℝ) :
    |(√t * ∑ i, heatSlope t F z i * v i)| ≤ √((∑ i, v i^2) * ((π/2)^2*L)) := by
  rw [← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt ((heatAverage_direction_sq ht ht' F z v).trans
    (mul_le_mul_of_nonneg_left (heatSlope_sq_block hL hf ht ht' hL (S := ∅)
      (fun x y _ => hf x y) (J := Finset.univ) (fun _ _ h => h) z)
      (Finset.sum_nonneg fun _ _ => sq_nonneg _)))

theorem heatAverage_contract (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 ≤ t) (ht' : t < 1) :
    (∫ z, heatAverage t F z ^ 2 ∂normalVector ι) ≤ (∫ z, F z ^ 2 ∂normalVector ι) := by
  have hh (i : ι) : (√t)^2 + (√(1-t))^2 = 1 := by
    rw [sq_sqrt ht,sq_sqrt (sub_nonneg.mpr ht'.le)]; ring
  exact sub_nonneg.mp ((normalVariation_eq (a := fun _ => √t) (b := fun _ => √(1-t))
    hh hL hf) ▸ normalVariation_nonneg _ _ _)

theorem heatAverage_weighted_square (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1) (v : ι → ℝ) :
    (∫ z, normalLinear v z ^ 2 * heatAverage t F z ^ 2 ∂normalVector ι) ≤ (∑ i, v i^2) * (2*(∫ z, F z ^ 2 ∂normalVector ι) + 4*(∫ z, heatEnergy Finset.univ t F z ∂normalVector ι)) := by
  let G := fun z => (√t * ∑ i, heatSlope t F z i * v i)
  have hv : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hm := measurable_heatSlope (euclideanLipSq_lipschitz hL hf).continuous.measurable t
  have hg : Measurable G := measurable_const.mul (Finset.measurable_sum _ fun i _ =>
    ((measurable_pi_apply i).comp hm).mul_const _)
  have he := normalLinear_weighted_square (v := v) hL (heatAverage_lip hL hf ht ht') hg
    (fun z => heatAverage_hasLineDerivAt hL hf ht ht' z v)
    (sqrt_nonneg _) (fun z => heatAverage_direction_bound hL hf ht ht' z v)
  have hi := (heatEnergy_integrable hL hf ht ht' Finset.univ).const_mul (∑ i, v i^2)
  have hj : Integrable (fun z => G z^2) (normalVector ι) := by
    refine hi.mono' (hg.pow_const _).aestronglyMeasurable (ae_of_all _ fun z => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
    exact heatAverage_direction_sq ht ht' F z v
  have hx := integral_mono hj hi (fun z => heatAverage_direction_sq ht ht' F z v)
  rw [integral_const_mul] at hx
  refine he.trans ((add_le_add (mul_le_mul_of_nonneg_left (heatAverage_contract hL hf ht ht')
    (by positivity)) (mul_le_mul_of_nonneg_left hx (by positivity))).trans_eq ?_)
  ring

end FPP3
