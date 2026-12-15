module

public import FPP3.Prism.SmoothedCosine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional linear forms at two dyadic observation levels
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {τ t s K E M : ℝ} {J : ℕ → Set ι}


noncomputable def mixedLinear (t : ℝ) (v y x : ι → ℝ) : ℝ :=
  normalLinear v (normalMix (fun _ : ι => √t) (fun _ : ι => √(1-t)) x y)

theorem measurable_mixedLinear (t : ℝ) (v : ι → ℝ) :
    Measurable (Function.uncurry (mixedLinear t v)) := by
  have he : Measurable (normalLinear v) := by
    exact (euclideanLipSq_lipschitz (Finset.sum_nonneg fun _ _ => sq_nonneg _)
      (normalLinear_lip v)).continuous.measurable
  exact he.comp ((measurable_normalMix _ _).comp measurable_swap)

theorem mixedLinear_lip (ht : 0 ≤ t) (hv : (∑ i, v i^2) ≤ K) (y : ι → ℝ) :
    EuclideanLipSq (K*t) (mixedLinear t v y) := by
  have hk : 0 ≤ K := (Finset.sum_nonneg (fun _ _ => sq_nonneg _)).trans hv
  have he : EuclideanLipSq K (normalLinear v) := fun x z => (normalLinear_lip v x z).trans
    (mul_le_mul_of_nonneg_right hv (Finset.sum_nonneg fun _ _ => sq_nonneg _))
  exact normalMix_left_lip hk he (fun _ => (sq_sqrt ht).le) _ y

theorem mixedLinear_depends (hv : ∀ i ∉ S, v i = 0) (t : ℝ) (y : ι → ℝ) :
    DependsOn (mixedLinear t v y) S := by
  intro x z h
  refine normalLinear_depends hv fun i hi => ?_
  simp only [normalMix,Pi.add_apply,Pi.mul_apply,h i hi]

theorem mixedLinear_preserving (ht : 0 ≤ t) (ht' : t ≤ 1) :
    MeasurePreserving (fun z : (ι → ℝ) × (ι → ℝ) => normalMix (fun _ : ι => √t) (fun _ : ι => √(1-t)) z.2 z.1)
      (normalPairLaw ι) (normalVector ι) :=
  (normalMix_preserving (cosine_heat_unit ht ht')).comp Measure.measurePreserving_swap

theorem mixedLinear_square_integrable (ht : 0 ≤ t) (ht' : t ≤ 1) (v : ι → ℝ) :
    Integrable (fun z : (ι → ℝ) × (ι → ℝ) => mixedLinear t v z.1 z.2 ^ 2)
      ((normalVector ι).prod (normalVector ι)) := by
  have hi := (euclideanLipSq_memLp (Finset.sum_nonneg fun _ _ => sq_nonneg _)
    (normalLinear_lip v)).integrable_sq
  exact ((mixedLinear_preserving ht ht').integrable_comp hi.aestronglyMeasurable).mpr hi

theorem mixedLinear_second (ht : 0 ≤ t) (ht' : t ≤ 1) (v : ι → ℝ) :
    freshPower (normalVector ι) (mixedLinear t v) 2 = (∑ i, v i^2) := by
  have he := (euclideanLipSq_lipschitz (Finset.sum_nonneg fun _ _ => sq_nonneg _)
    (normalLinear_lip v)).continuous.measurable
  unfold freshPower
  rw [← integral_prod _ (mixedLinear_square_integrable ht ht' v),← normalLinear_square]
  exact preserving_integral_real (mixedLinear_preserving ht ht') (he.pow_const 2)

theorem mixedLinear_tail (ht : 0 ≤ t) (hv : ∀ i ∉ S, v i = 0) (hs : 0 ≤ s) :
    meanProjectionTail (normalVector ι) (mixedLinear t v) S s ≤
      (π/2)^2*(2*(((∑ i, v i^2)*t)*s)) := by
  have he : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hh (y) := projection_variation_le (mul_nonneg he ht)
    (mixedLinear_lip ht (le_refl (∑ i, v i^2)) y) le_rfl
    (unobservedLipSq_zero (mixedLinear_depends hv t y)) hs
  simp only [add_zero] at hh
  have hu := integral_mono_of_nonneg (μ := normalVector ι)
    (ae_of_all _ fun _ => normalVariation_nonneg _ _ _)
    (integrable_const _) (ae_of_all _ hh)
  rw [integral_const,probReal_univ,one_smul] at hu
  exact hu

end FPP3
