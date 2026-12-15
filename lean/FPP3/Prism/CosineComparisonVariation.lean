module

public import FPP3.Prism.CosineComparisonLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Residual variance in terms of the squared change of slope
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


theorem cosineComparison_variation (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K)
    (hu' : ∀ i ∉ S, u i = 0) (hv' : ∀ y i, i ∉ S → V y i = 0)
    (hs : 0 ≤ s) (hs' : s ≤ 1) :
    normalVariation (projectionLeft S s) (projectionRight S s)
      (cosineComparison τ t u V) ≤ (16*(π/2)^2*(τ^2+K))*t*markDifference u V*s := by
  let D := fun y x => smoothedCosine τ t u x - smoothedCosine τ t (V y) x
  have hm : Measurable (Function.uncurry D) := by
    have hh := measurable_smoothedCosine (ι := ι) τ t
    have h1 : Measurable (fun z : (ι → ℝ) × (ι → ℝ) => smoothedCosine τ t u z.2) :=
      measurable_pair_evaluation hh measurable_const measurable_snd
    have h2 : Measurable (fun z : (ι → ℝ) × (ι → ℝ) => smoothedCosine τ t (V z.1) z.2) :=
      measurable_pair_evaluation hh (hV.comp measurable_fst) measurable_snd
    exact h1.sub h2
  have hb (y x) : |D y x| ≤ 4*τ^2+4*τ^2 :=
    (abs_sub _ _).trans (add_le_add (smoothedCosine_bound _ _ _ _) (smoothedCosine_bound _ _ _ _))
  rw [cosineComparison_eq hV]
  refine (averaged_normalVariation (normalVector ι) hm hb _ _).trans ?_
  have hi := ((integrable_markDifference hV hu hv).const_mul ((16*(π/2)^2*(τ^2+K))*t)).mul_const s
  rw [markDifference,← integral_const_mul,← integral_mul_const]
  exact integral_mono_of_nonneg (ae_of_all _ fun _ => normalVariation_nonneg _ _ _)
    hi (ae_of_all _ fun y => smoothedCosine_sub_variation hτ ht ht' (hv y) hu' (hv' y) hs hs')

theorem centeredComparison_variation (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K)
    (hu' : ∀ i ∉ S, u i = 0) (hv' : ∀ y i, i ∉ S → V y i = 0)
    (hs : 0 ≤ s) (hs' : s ≤ 1) :
    normalVariation (projectionLeft S s) (projectionRight S s)
      (centeredComparison τ t u V) ≤ (16*(π/2)^2*(τ^2+K))*t*markDifference u V*s := by
  unfold centeredComparison
  rw [normalVariation_sub_const _ _ (measurable_cosineComparison_fixed hV τ t u)
    (cosineComparison_bound hV τ t u)]
  exact cosineComparison_variation hτ ht ht' hV hu hv hu' hv' hs hs'

theorem projection_variation_one (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (S : Set ι) :
    normalVariation (projectionLeft S 1) (projectionRight S 1) F = variance F (normalVector ι) := by
  have hl : projectionLeft S 1 = 0 := by
    funext i
    simp [projectionLeft]
  have hr : projectionRight S 1 = 1 := by
    funext i
    by_cases hi : i ∈ S <;> simp [projectionRight,hi]
  have hh (x : ι → ℝ) : EuclideanLipSq L (fun y => F (normalMix 0 1 x y)) := by
    simpa only [normalMix,zero_mul,one_mul,zero_add] using hf
  rw [hl,hr,normalVariation_fiber hL (euclideanLipSq_lipschitz hL hf).continuous.measurable hh]
  simp only [normalMix,zero_mul,one_mul,zero_add,integral_const,probReal_univ,one_smul]

theorem centeredComparison_second (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hV : Measurable V) (hu : (∑ i, u i^2) ≤ K) (hv : ∀ y, (∑ i, V y i^2) ≤ K)
    (hu' : ∀ i ∉ S, u i = 0) (hv' : ∀ y i, i ∉ S → V y i = 0) :
    (∫ x, centeredComparison τ t u V x ^ 2 ∂normalVector ι) ≤ (16*(π/2)^2*(τ^2+K))*t*markDifference u V := by
  have hk : 0 ≤ K := (Finset.sum_nonneg fun _ _ => sq_nonneg _).trans hu
  have hl := cosineComparison_lip hτ ht ht' hV hu hv
  have hh := cosineComparison_variation hτ ht ht' hV hu hv hu' hv' zero_le_one le_rfl
  rw [projection_variation_one (by positivity) hl,variance_eq_integral
    (measurable_cosineComparison_fixed hV τ t u).aemeasurable,mul_one] at hh
  exact hh

end FPP3
