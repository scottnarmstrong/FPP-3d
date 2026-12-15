module

public import FPP3.Prism.LinearTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mixed tail after averaging over both Gaussian inputs
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

theorem linearTail_average (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 ≤ t) (ht' : t < 1)
    (v : ι → ℝ) (u : ℝ) :
    (∫ x, linearTail F v u x ∂normalVector ι) ≤
      2 * normalVariation (fun _ => √t) (fun _ => √(1-t)) F +
      (4/u^2) * ((∫ z, normalLinear v z ^ 2 * heatAverage t F z ^ 2 ∂normalVector ι) +
        (∫ z, heatAverage t F z ^ 2 ∂normalVector ι) * (∑ i, v i^2)) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have ha (i : ι) : (√t)^2 + (√(1-t))^2 = 1 := by
    rw [sq_sqrt ht,sq_sqrt (sub_nonneg.mpr ht'.le)]; ring
  have hh := heatAverage_lip hL hf ht ht'
  have hv := normalLinear_weight_integrable hL hh v
  have hp := measurePreserving_fst (μ := normalVector ι) (ν := normalVector ι)
  have he (z : (ι → ℝ) × (ι → ℝ)) := linearTail_mix ht ht' F v u z
  have hi := normalMix_integrable (a := fun _ => √t) (b := fun _ => √(1-t)) ha
    (linearTail_integrable hL hf v u)
  have hj := (normalResidual_memLp (a := fun _ => √t) (b := fun _ => √(1-t)) ha hL hf).integrable_sq
  have hx : Integrable (fun z => (normalLinear v z.1)^2 * (heatAverage t F z.1)^2)
      (normalPairLaw ι) := (hp.integrable_comp hv.aestronglyMeasurable).mpr hv
  have hy : Integrable (fun z => (heatAverage t F z.1)^2 * (normalLinear v z.2)^2)
      (normalPairLaw ι) := ((euclideanLipSq_memLp hL hh).integrable_sq).mul_prod
        (normal_projection_memLp v).integrable_sq
  have hxy : Integrable (fun z => (normalLinear v z.1)^2 * (heatAverage t F z.1)^2 +
      (heatAverage t F z.1)^2 * (normalLinear v z.2)^2) (normalPairLaw ι) := hx.add hy
  have hz := integral_mono hi ((hj.const_mul 2).add (hxy.const_mul (4/u^2))) he
  simp only [Pi.add_apply] at hz
  rw [normalMix_integral ha (measurable_linearTail hm v u),
    integral_add (hj.const_mul 2) (hxy.const_mul _),
    integral_const_mul,integral_const_mul,integral_add hx hy] at hz
  have hv' : Measurable (fun z => normalLinear v z ^ 2 * heatAverage t F z ^ 2) :=
    ((euclideanLipSq_lipschitz (Finset.sum_nonneg fun _ _ => sq_nonneg _) (normalLinear_lip v)).continuous.measurable.pow_const _).mul
      ((euclideanLipSq_lipschitz hL hh).continuous.measurable.pow_const _)
  rw [normalPairLaw,preserving_integral_real hp hv',
    integral_prod_mul (f := fun z => heatAverage t F z ^ 2) (g := fun z => normalLinear v z ^ 2),
    normalLinear_square] at hz
  exact hz

theorem linearTail_heat (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 ≤ t) (ht' : t < 1)
    (v : ι → ℝ) (u : ℝ) :
    (∫ x, linearTail F v u x ∂normalVector ι) ≤
      2 * normalVariation (fun _ => √t) (fun _ => √(1-t)) F +
      (4/u^2) * ((∑ i, v i^2) * (3*(∫ z, F z ^ 2 ∂normalVector ι) + 4*(∫ z, heatEnergy Finset.univ t F z ∂normalVector ι))) := by
  refine (linearTail_average hL hf ht ht' v u).trans ?_
  refine add_le_add_right (mul_le_mul_of_nonneg_left ?_ (by positivity)) _
  exact (add_le_add (heatAverage_weighted_square hL hf ht ht' v)
    (mul_le_mul_of_nonneg_right (heatAverage_contract hL hf ht ht')
      (Finset.sum_nonneg fun _ _ => sq_nonneg _))).trans_eq (by ring)

theorem linearTail_dyadic (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hv : (∑ i, v i^2) ≤ R) (u : ℝ) (j : ℕ) :
    (∫ x, linearTail F v u x ∂normalVector ι) ≤
      2 * heatTail (exposureVariance j) F +
      (4/u^2) * (R * (3*(∫ z, F z ^ 2 ∂normalVector ι) + 4*heatMoment Finset.univ j F)) := by
  obtain ⟨hl,hu⟩ := exposureVariance_bounds j
  have hh := linearTail_heat hL hf (sub_nonneg.mpr hu) (sub_lt_self 1 hl) v u
  rw [sub_sub_cancel] at hh
  refine hh.trans (add_le_add_right (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right hv ?_) (by positivity)) _)
  exact add_nonneg (mul_nonneg (by norm_num) (integral_nonneg fun _ => sq_nonneg _))
    (mul_nonneg (by norm_num) (heatMoment_nonneg _ _ _))

end FPP3
