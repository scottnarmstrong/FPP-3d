module

public import FPP3.Prism.TestDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian entropy at the first projection
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι}


theorem normal_gap_bernstein (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hs : (π/2)^2 * (θ^2 * L) ≤ 1 / 12) :
    θ * |likelihoodGap (normalVector ι) q F| ≤ atomInformation (normalVector ι) q +
    2*θ^2*(∫ x, F x^2 ∂normalVector ι)*(∫ x, q x ∂normalVector ι) := by
  have he (i : ι) : (0 : ι → ℝ) i ^ 2 + (1 : ι → ℝ) i ^ 2 = 1 := by simp
  have hh := normalAverage_gibbs he hq
    (euclideanLipSq_lipschitz hL hf).continuous.measurable
    ((euclideanLipSq_memLp hL hf).integrable (by norm_num)) hL
    (fun x => by simpa only [normalMix,zero_mul,one_mul,zero_add] using hf) hs
  have hu : normalDiscrepancy 0 1 q F = 0 := by
    simp [normalDiscrepancy,likelihoodGap,normalAverage,normalMix,integral_const,probReal_univ]
  rw [hu,sub_zero,normalVariation_eq he hL hf] at hh
  exact hh.trans (add_le_add_right
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (sub_le_self _
      (integral_nonneg (fun _ => sq_nonneg _))) (by positivity)) (likelihood_integral_bounds hq).1) _)

theorem normalDiscrepancy_bernstein (h : ∀ i, a i^2 + b i^2 = 1)
    (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hs : (π/2)^2 * (θ^2 * L) ≤ 1 / 12) :
    θ * |normalDiscrepancy a b q F| ≤
      atomInformation (normalVector ι) (normalAverage a b q) +
      2*θ^2*(∫ x, F x^2 ∂normalVector ι)*(∫ x, q x ∂normalVector ι) := by
  have hh := normal_gap_bernstein (normalAverage_unit a b hq)
    hL (normalAverage_lip_le h hL hf) hs
  rw [normalAverage_integral h hq.1 (likelihood_integrable hq)] at hh
  have hv := normalVariation_nonneg a b F
  rw [normalVariation_eq h hL hf] at hv
  exact hh.trans (add_le_add_right
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (sub_nonneg.mp hv) (by positivity))
      (likelihood_integral_bounds hq).1) _)

end FPP3
