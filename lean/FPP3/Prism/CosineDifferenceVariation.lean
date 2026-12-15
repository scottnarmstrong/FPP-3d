module

public import FPP3.Prism.CosineDifferenceVariance
public import FPP3.Prism.ResidualMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian projection error of a nonlinear difference
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {A N : (ι → ℝ) → ℝ} {K E τ : ℝ} {J : ℕ → Set ι}


theorem normalVariation_fiber_integrable (hu : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L)
    (hn : EuclideanLipSq L N) :
    Integrable (fun x => variance (fun y => N (normalMix a b x y)) (normalVector ι))
      (normalVector ι) := by
  have hh := normalMix_right_lip hL hn a
    (show ∀ i, b i^2 ≤ 1 from fun i => by linarith only [hu i,sq_nonneg (a i)])
  have he := (normalResidual_memLp hu hL hn).integrable_sq
  unfold normalPairLaw at he
  refine he.integral_prod_left.congr (ae_of_all _ fun x => ?_)
  exact (variance_eq_integral (euclideanLipSq_memLp (by positivity) (hh x)).aemeasurable).symm

theorem cosineDifference_variation (hu : ∀ i, a i^2 + b i^2 = 1)
    (ht : 0 < τ) (hK : 0 ≤ K) (ha : EuclideanLipSq K A)
    (hL : 0 ≤ L) (hn : EuclideanLipSq L N)
    (hR : 0 ≤ R) (har : ∀ x, EuclideanLipSq R (fun y => A (normalMix a b x y))) :
    normalVariation a b (fun x => cosineDifference τ (A x) (N x)) ≤ 8*τ^2*normalVariation a b N +
      8*((π/2)^2*R)*(∫ x, N x^2 ∂normalVector ι) := by
  have hk := normalMix_right_lip hL hn a
    (show ∀ i, b i^2 ≤ 1 from fun i => by linarith only [hu i,sq_nonneg (a i)])
  have hn' := (euclideanLipSq_lipschitz hL hn).continuous.measurable
  have hh := (euclideanLipSq_lipschitz (by positivity) (cosineDifference_lip ht ha hn)).continuous.measurable
  have hi := normalVariation_fiber_integrable hu hL hn
  have he := (euclideanLipSq_memLp hL (normalAverage_lip_le hu hL hn)).integrable_sq
  have hm := normalVariation_nonneg a b N
  rw [normalVariation_eq hu hL hn] at hm
  refine le_trans ?_ (add_le_add_right
    (mul_le_mul_of_nonneg_left (sub_nonneg.mp hm) (by positivity : 0 ≤ 8*((π/2)^2*R))) _)
  rw [normalVariation_fiber (by positivity) hh
    (fun x => cosineDifference_lip ht (har x) (hk x)),
    normalVariation_fiber (by positivity) hn' hk,← integral_const_mul,← integral_const_mul,
    ← integral_add (hi.const_mul (8*τ^2)) (he.const_mul (8*((π/2)^2*R)))]
  refine integral_mono_of_nonneg (ae_of_all _ fun _ => variance_nonneg _ _)
    ((hi.const_mul _).add (he.const_mul _)) (ae_of_all _ fun x => ?_)
  refine (cosineDifference_variance ht hR (har x) (by positivity) (hk x)).trans ?_
  refine add_le_add_right ?_ _
  exact (mul_le_mul_of_nonneg_left (normalVector_variance hR (har x)) (by positivity)).trans_eq
    (by unfold normalAverage; ring)

end FPP3
