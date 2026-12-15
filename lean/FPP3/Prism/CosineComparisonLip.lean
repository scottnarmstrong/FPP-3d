module

public import FPP3.Prism.CosineComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform norm and Lipschitz bounds for the conditional comparison
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {τ t s K E M : ℝ} {J : ℕ → Set ι}
variable {V : (ι → ℝ) → ι → ℝ} {Ω : Type*} [MeasurableSpace Ω]
    {U' : Ω → ι → ℝ} {V' : Ω → (ι → ℝ) → ι → ℝ}


theorem vector_difference_sq (hu : (∑ i, u i^2) ≤ K) (hv : (∑ i, v i^2) ≤ K) :
    (∑ i, (u i - v i)^2) ≤ 4*K := by
  have hh := Finset.sum_le_sum (s := Finset.univ) fun i _ =>
    (show (u i - v i)^2 ≤ 2*(u i)^2 + 2*(v i)^2 by nlinarith only [sq_nonneg (u i+v i)])
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum] at hh
  linarith only [hu,hv,hh]

theorem integrable_markDifference (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K) :
    Integrable (fun y => ∑ i, (u i - V y i)^2) (normalVector ι) := by
  refine bounded_integrable_real (M := 4*K) (Finset.measurable_sum _ fun i _ =>
    (measurable_const.sub ((measurable_pi_apply i).comp hV)).pow_const _) ?_
  intro y
  rw [abs_of_nonneg (Finset.sum_nonneg fun _ _ => sq_nonneg _)]
  exact vector_difference_sq hu (hv y)

theorem markDifference_le (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K) : markDifference u V ≤ 4*K := by
  have hh := integral_mono (integrable_markDifference hV hu hv) (integrable_const _)
    (fun y => vector_difference_sq hu (hv y))
  rw [integral_const,probReal_univ,one_smul] at hh
  exact hh

theorem averaged_difference_lip {F : (ι → ℝ) → (ι → ℝ) → ℝ}
    (hm : Measurable (Function.uncurry F)) (hb : ∀ v x, |F v x| ≤ M)
    (hV : Measurable V) (hL : 0 ≤ L)
    (hu : EuclideanLipSq L (F u)) (hv : ∀ y, EuclideanLipSq L (F (V y))) :
    EuclideanLipSq (4*L) (fun x => F u x - ∫ y, F (V y) x ∂normalVector ι) := by
  let G := fun z : (ι → ℝ) × (ι → ℝ) => F (V z.2) z.1
  have hi (x) : Integrable (fun y => G (x,y)) (normalVector ι) :=
    bounded_integrable_real (measurable_pair_evaluation hm hV (measurable_const (a := x)))
      (fun y => hb (V y) x)
  have he := projectInput_lipschitz (G := G) hL hi hv
  intro x z
  change ((F u x - projectInput (normalVector ι) G x) -
    (F u z - projectInput (normalVector ι) G z))^2 ≤ _
  rw [sub_sub_sub_comm]
  linarith only [hu x z,he x z,sq_nonneg ((F u x - F u z) +
    (projectInput (normalVector ι) G x - projectInput (normalVector ι) G z))]

theorem cosineComparison_lip (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K) :
    EuclideanLipSq (t*(16*τ^2*K)) (cosineComparison τ t u V) := by
  have hk : 0 ≤ K := (Finset.sum_nonneg fun _ _ => sq_nonneg _).trans hu
  rw [show t*(16*τ^2*K) = 4*(4*τ^2*K*t) by ring]
  exact averaged_difference_lip (measurable_smoothedCosine τ t)
    (smoothedCosine_bound τ t) hV (by positivity) (smoothedCosine_lip hτ ht ht' hu)
    (fun y => smoothedCosine_lip hτ ht ht' (hv y))

theorem centeredComparison_lip (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K) :
    EuclideanLipSq (t*(16*τ^2*K)) (centeredComparison τ t u V) := by
  intro x z
  rw [centeredComparison,centeredComparison,sub_sub_sub_cancel_right]
  exact cosineComparison_lip hτ ht ht' hV hu hv x z

theorem centeredComparison_depends (hu' : ∀ i ∉ S, u i = 0) (hv' : ∀ y i, i ∉ S → V y i = 0) (τ t : ℝ) :
    DependsOn (centeredComparison τ t u V) S := by
  intro x z h
  have he (y) := smoothedCosine_depends (hv' y) τ t h
  simp only [centeredComparison,cosineComparison,he,smoothedCosine_depends hu' τ t h]

theorem centeredComparison_nested (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K)
    (hu' : ∀ l i, i ∉ J l → u i = 0) (hv' : ∀ y l i, i ∉ J l → V y i = 0) :
    NestedLip (t*(16*τ^2*K)) J (centeredComparison τ t u V) := by
  have hk : 0 ≤ K := (Finset.sum_nonneg fun _ _ => sq_nonneg _).trans hu
  refine ⟨centeredComparison_lip hτ ht ht' hV hu hv,fun l => ?_⟩
  exact unobservedLipSq_mono (unobservedLipSq_zero
    (centeredComparison_depends (hu' l) (fun y => hv' y l) τ t))
    (mul_nonneg (by positivity) (exposureVariance_bounds l).1.le) Set.Subset.rfl

end FPP3
