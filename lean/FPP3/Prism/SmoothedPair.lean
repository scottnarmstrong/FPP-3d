module

public import FPP3.Prism.MixedLinear
public import FPP3.Prism.GaussianTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variance of a difference of two smoothed linear cosines
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {τ t s K E M : ℝ} {J : ℕ → Set ι}


theorem mixedLinear_sub (u v y x : ι → ℝ) (t : ℝ) :
    mixedLinear t v y x + mixedLinear t (u-v) y x = mixedLinear t u y x := by
  simp only [mixedLinear,normalLinear,Pi.sub_apply,← Finset.sum_add_distrib,← mul_add,add_sub_cancel]

theorem smoothedCosine_sub (u v : ι → ℝ) (τ t : ℝ) :
    (fun x => smoothedCosine τ t u x - smoothedCosine τ t v x) =
      fun x => ∫ y, cosineDifference τ (mixedLinear t v y x) (mixedLinear t (u-v) y x) ∂normalVector ι := by
  funext x
  have hi (w : ι → ℝ) : Integrable (fun y => cosineTest τ (mixedLinear t w y x)) (normalVector ι) :=
    integrable_cosineTest ((measurable_mixedLinear t w).comp
      (measurable_id.prodMk measurable_const)).aemeasurable _
  simp only [cosineDifference,mixedLinear_sub]
  rw [integral_sub (hi u) (hi v)]
  rfl

theorem smoothedCosine_sub_variation (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hK : (∑ i, v i^2) ≤ K) (hu : ∀ i ∉ S, u i = 0) (hv : ∀ i ∉ S, v i = 0)
    (hs : 0 ≤ s) (hs' : s ≤ 1) :
    normalVariation (projectionLeft S s) (projectionRight S s)
      (fun x => smoothedCosine τ t u x - smoothedCosine τ t v x) ≤
      (16*(π/2)^2*(τ^2+K))*t*(∑ i, (u i-v i)^2)*s := by
  have hk : 0 ≤ K := (Finset.sum_nonneg fun _ _ => sq_nonneg _).trans hK
  have he : 0 ≤ (∑ i, (u-v) i ^ 2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hm : Measurable (Function.uncurry (fun y x => cosineDifference τ (mixedLinear t v y x) (mixedLinear t (u-v) y x))) := by
    have hc : Continuous (cosineTest τ) := by unfold cosineTest; fun_prop
    have ha := measurable_mixedLinear t v
    exact (hc.measurable.comp (ha.add (measurable_mixedLinear t (u-v)))).sub (hc.measurable.comp ha)
  rw [smoothedCosine_sub]
  refine (averaged_normalVariation (normalVector ι) hm (fun _ _ => cosineDifference_bound _ _ _) _ _).trans ?_
  have hd (i) (hi : i ∉ S) : (u-v) i = 0 := by simp [hu i hi,hv i hi]
  have hh := meanProjectionTail_cosineDifference hτ (mul_nonneg hk ht) (mixedLinear_lip ht hK)
    (mul_nonneg he ht) (mixedLinear_lip ht (le_refl (∑ i, (u-v) i ^ 2)))
    (mixedLinear_square_integrable ht ht' (u-v)).integral_prod_left
    (measurable_mixedLinear t (u-v)) (fun w => mixedLinear_depends hv t w) hs hs'
  rw [mixedLinear_second ht ht'] at hh
  refine hh.trans ((add_le_add_left (mul_le_mul_of_nonneg_left
    (mixedLinear_tail ht hd hs) (by positivity)) _).trans_eq ?_)
  simp only [Pi.sub_apply]
  ring

end FPP3
