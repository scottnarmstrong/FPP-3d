module

public import FPP3.Prism.HeatDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian Poincaré after smoothing a Lipschitz observable
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {l r : ι → ℝ}

theorem heatAverage_mix_lip (h : ∀ i, l i^2 + r i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1) (x : ι → ℝ) :
    EuclideanLipSq L (fun y => heatAverage t F (normalMix l r x y)) := by
  have hr (i : ι) : r i^2 ≤ 1 := by linarith only [h i,sq_nonneg (l i)]
  simpa only [mul_one] using normalMix_right_lip hL
    (heatAverage_lip hL hf ht ht') l hr x

theorem heatAverage_gradient (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (l r x : ι → ℝ) (hy : DifferentiableAt ℝ (fun y => heatAverage t F (normalMix l r x y)) y) :
    gradientEnergy (fun y => heatAverage t F (normalMix l r x y)) y =
      (∑ i, t * r i^2 * heatSlope t F (normalMix l r x y) i^2) := by
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [heatAverage_coordinate hL hf ht ht' l r x hy,mul_pow,mul_pow,sq_sqrt ht]
  ring

theorem heatAverage_variance (h : ∀ i, l i^2 + r i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1) (x : ι → ℝ)
    (hi : Integrable (fun y => G (normalMix l r x y)) (normalVector ι))
    (hu : ∀ z, (∑ i, t * r i^2 * heatSlope t F z i^2) ≤ G z) :
    variance (fun y => heatAverage t F (normalMix l r x y)) (normalVector ι) ≤
      (π/2)^2 * normalAverage l r G x := by
  have hh := heatAverage_mix_lip h hL hf ht ht' x
  have hl := euclideanLipSq_lipschitz hL hh
  have hd := normalVector_ae_differentiableAt hl
  have hj := integrable_gradientEnergy hL hh
  refine (normalVector_poincare hl.locallyLipschitz hd
    ((euclideanLipSq_memLp hL hh).integrable (by norm_num)) hj).trans ?_
  refine mul_le_mul_of_nonneg_left (integral_mono_ae hj hi ?_) (sq_nonneg _)
  filter_upwards [hd] with y hy
  rw [heatAverage_gradient hL hf ht ht' l r x hy]
  exact hu _

theorem heatAverage_poincare (h : ∀ i, l i^2 + r i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hg : Measurable G) (hi : Integrable G (normalVector ι))
    (hu : ∀ z, (∑ i, t * r i^2 * heatSlope t F z i^2) ≤ G z) :
    normalVariation l r (heatAverage t F) ≤
      (π/2)^2 * ∫ z, G z ∂normalVector ι := by
  have hm := (euclideanLipSq_lipschitz hL (heatAverage_lip hL hf ht ht')).continuous.measurable
  rw [normalVariation_fiber hL hm (heatAverage_mix_lip h hL hf ht ht'),
    ← normalAverage_integral h hg hi,← integral_const_mul]
  refine integral_mono_of_nonneg (ae_of_all _ fun _ => variance_nonneg _ _)
    ((normalAverage_integrable h hi).const_mul _) ?_
  filter_upwards [(normalMix_integrable h hi).prod_right_ae] with x hx
  exact heatAverage_variance h hL hf ht ht' x hx hu

theorem heatAverage_poincare_block (h : ∀ i, l i^2 + r i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hr : ∀ i ∉ J, r i = 0) (hb : ∀ i ∈ J, t * r i^2 ≤ M) :
    normalVariation l r (heatAverage t F) ≤
      (π/2)^2 * M * (∫ z, heatEnergy J t F z ∂normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  rw [mul_assoc,← integral_const_mul]
  refine heatAverage_poincare h hL hf ht ht' (measurable_const.mul (measurable_heatEnergy hm J t))
    ((heatEnergy_integrable hL hf ht ht' J).const_mul _) ?_
  intro z
  rw [heatEnergy,Finset.mul_sum]
  have he (i : ι) (_ : i ∈ Finset.univ) (hi : i ∉ J) :
      t * r i^2 * heatSlope t F z i^2 = 0 := by simp [hr i hi]
  rw [← Finset.sum_subset (Finset.subset_univ J) he]
  exact Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (hb i hi) (sq_nonneg _)

end FPP3
