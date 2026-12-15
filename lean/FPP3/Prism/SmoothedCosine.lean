module

public import FPP3.Prism.AveragedVariation
public import FPP3.Prism.CosineDifferenceBudget
public import FPP3.Prism.HeatDerivative
public import FPP3.Prism.FirstProjection
public import FPP3.Prism.LinearHeat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The linear cosine at older observation levels
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {τ t s K E M : ℝ} {J : ℕ → Set ι}


noncomputable def linearCosine (τ : ℝ) (v x : ι → ℝ) : ℝ :=
  cosineTest τ (normalLinear v x)

noncomputable def smoothedCosine (τ t : ℝ) (v : ι → ℝ) : (ι → ℝ) → ℝ :=
  heatAverage t (linearCosine τ v)

theorem measurable_linearCosine (τ : ℝ) :
    Measurable (Function.uncurry (linearCosine (ι := ι) τ)) := by
  have he : Continuous (cosineTest τ) := by unfold cosineTest; fun_prop
  refine he.measurable.comp ?_
  exact Finset.measurable_sum _ fun i _ =>
    ((measurable_pi_apply i).comp measurable_snd).mul ((measurable_pi_apply i).comp measurable_fst)

theorem linearCosine_bound (τ : ℝ) (v x : ι → ℝ) : |linearCosine τ v x| ≤ 4*τ^2 := by
  unfold linearCosine
  rw [abs_of_nonneg (cosineTest_nonneg _ _)]
  exact cosineTest_le _ _

theorem measurable_smoothedCosine (τ t : ℝ) :
    Measurable (Function.uncurry (smoothedCosine (ι := ι) τ t)) :=
  measurable_normalAverage_family (measurable_linearCosine τ) _ _

theorem smoothedCosine_bound (τ t : ℝ) (v x : ι → ℝ) :
    |smoothedCosine τ t v x| ≤ 4*τ^2 :=
  normalAverage_abs_le _ _ ((measurable_linearCosine τ).comp (measurable_const.prodMk measurable_id))
    (linearCosine_bound τ v) x

omit [Fintype ι] in
theorem cosine_heat_unit (ht : 0 ≤ t) (ht' : t ≤ 1) (_ : ι) :
    (√t)^2 + (√(1-t))^2 = 1 := by
  rw [sq_sqrt ht,sq_sqrt (sub_nonneg.mpr ht')]
  ring

theorem linearCosine_lip (hτ : 0 < τ) (hv : (∑ i, v i^2) ≤ K) :
    EuclideanLipSq (4*τ^2*K) (linearCosine τ v) := by
  intro x y
  have hh := sq_le_sq.mpr ((cosineTest_lipschitz hτ (normalLinear v x)
    (normalLinear v y)).trans (le_abs_self _))
  rw [mul_pow,sq_abs,mul_pow,show (2:ℝ)^2=4 by norm_num] at hh
  rw [mul_assoc]
  exact hh.trans (mul_le_mul_of_nonneg_left ((normalLinear_lip v x y).trans
    (mul_le_mul_of_nonneg_right hv (Finset.sum_nonneg fun _ _ => sq_nonneg _))) (by positivity))

theorem smoothedCosine_lip (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1) (hv : (∑ i, v i^2) ≤ K) :
    EuclideanLipSq (4*τ^2*K*t) (smoothedCosine τ t v) := by
  have hk : 0 ≤ K := (Finset.sum_nonneg (fun _ _ => sq_nonneg _)).trans hv
  exact normalAverage_lip (cosine_heat_unit ht ht') (by positivity)
    (linearCosine_lip hτ hv) ht (fun _ => (sq_sqrt ht).le)

theorem normalLinear_depends (hv : ∀ i ∉ S, v i = 0) : DependsOn (normalLinear v) S := by
  intro x y h
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases hi : i ∈ S
  · rw [h i hi]
  · simp [hv i hi]

theorem smoothedCosine_depends (hv : ∀ i ∉ S, v i = 0) (τ t : ℝ) :
    DependsOn (smoothedCosine τ t v) S := by
  intro x y h
  refine integral_congr_ae (ae_of_all _ fun z => congrArg (cosineTest τ) ?_)
  refine normalLinear_depends hv fun i hi => ?_
  simp only [normalMix,Pi.add_apply,Pi.mul_apply,h i hi]

theorem smoothedCosine_one (τ : ℝ) (v : ι → ℝ) :
    smoothedCosine τ 1 v = linearCosine τ v := by
  funext x
  simp [smoothedCosine,heatAverage,normalAverage,normalMix,show (fun _ : ι => (1:ℝ)) = 1 from rfl,
    show (fun _ : ι => (0:ℝ)) = 0 from rfl,integral_const,probReal_univ]

end FPP3
