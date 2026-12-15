module

public import FPP3.Prism.CosineDifferenceVariation
public import FPP3.Prism.FreshPower
public import FPP3.Prism.HeatMeans
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging conditional nonlinear bounds over selected profiles
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A N : Ω → (ι → ℝ) → ℝ} {K E τ : ℝ} {J : ℕ → Set ι}


theorem integrable_normalVariation (hu : ∀ i, a i^2 + b i^2 = 1)
    (hm : Measurable (Function.uncurry N)) (hL : 0 ≤ L)
    (hn : ∀ w, EuclideanLipSq L (N w))
    (hi : Integrable (fun w => ∫ x, N w x^2 ∂normalVector ι) P) :
    Integrable (fun w => normalVariation a b (N w)) P := by
  refine hi.mono (measurable_normalVariation hm a b).aestronglyMeasurable (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (normalVariation_nonneg _ _ _),
    normalVariation_eq hu hL (hn w),Real.norm_eq_abs]
  exact (sub_le_self _ (integral_nonneg (fun _ => sq_nonneg _))).trans (le_abs_self _)

theorem freshPower_cosineDifference (ht : 0 < τ) (hK : 0 ≤ K) (ha : ∀ w, EuclideanLipSq K (A w))
    (hL : 0 ≤ L) (hn : ∀ w, EuclideanLipSq L (N w))
    (hi : Integrable (fun w => ∫ x, N w x^2 ∂normalVector ι) P) :
    freshPower P (fun w x => cosineDifference τ (A w x) (N w x)) 2 ≤ 4*τ^2*freshPower P N 2 := by
  unfold freshPower
  rw [← integral_const_mul]
  exact integral_mono_of_nonneg (ae_of_all _ fun _ => integral_nonneg (fun _ => sq_nonneg _))
    (hi.const_mul _) (ae_of_all _ fun w => cosineDifference_second ht hK (ha w) hL (hn w))

theorem meanProjectionTail_cosineDifference (ht : 0 < τ) (hK : 0 ≤ K) (ha : ∀ w, EuclideanLipSq K (A w))
    (hL : 0 ≤ L) (hn : ∀ w, EuclideanLipSq L (N w))
    (hi : Integrable (fun w => ∫ x, N w x^2 ∂normalVector ι) P)
    (hm : Measurable (Function.uncurry N)) (hd : ∀ w, DependsOn (A w) S)
    {s : ℝ} (hs : 0 ≤ s) (hs' : s ≤ 1) :
    meanProjectionTail P (fun w x => cosineDifference τ (A w x) (N w x)) S s ≤
      8*τ^2*meanProjectionTail P N S s + 16*(π/2)^2*K*s*freshPower P N 2 := by
  have he := projection_unit S hs hs'
  have hu := integrable_normalVariation he hm hL hn hi
  unfold meanProjectionTail freshPower
  rw [← integral_const_mul,← integral_const_mul,
    ← integral_add (hu.const_mul _) (hi.const_mul _)]
  refine integral_mono_of_nonneg (ae_of_all _ fun _ => normalVariation_nonneg _ _ _)
    ((hu.const_mul _).add (hi.const_mul _)) (ae_of_all _ fun w => ?_)
  have hv := projection_mix_lip hK (ha w) le_rfl (unobservedLipSq_zero (hd w)) hs le_rfl
  refine (cosineDifference_variation he ht hK (ha w) hL (hn w) (by positivity) hv).trans_eq ?_
  ring

end FPP3
