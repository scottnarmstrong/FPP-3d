module

public import FPP3.Prism.GapAveraging
public import FPP3.Prism.SmoothedCosine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian rotation transfers the likelihood gap to a smoothed test
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {τ t s K E M : ℝ} {J : ℕ → Set ι}


theorem normalAverage_gap_rotation (hu : ∀ i, a i^2 + b i^2 = 1)
    (hq : UnitLikelihood q) (hm : Measurable F) (hi : Integrable F (normalVector ι)) :
    likelihoodGap (normalVector ι) q (normalAverage a b F) =
      ∫ y, likelihoodGap (normalVector ι) (fun x => q (normalMix a b x y)) F ∂normalVector ι := by
  let G := fun z : (ι → ℝ) × (ι → ℝ) => F (normalMix a b z.1 z.2)
  let r := fun z : (ι → ℝ) × (ι → ℝ) => q z.1
  have hr : UnitLikelihood r := likelihood_preserving measurable_fst hq
  have hg : Measurable G := hm.comp (measurable_normalMix a b)
  have he := likelihoodGap_preserving (normalPair_preserving hu) hr hg
  have hG : G ∘ normalPair a b = fun z => F z.1 := by
    funext z
    exact congrArg (fun x => F x.1) (normalPair_involution hu z)
  rw [hG] at he
  have hs := likelihood_preserving (normalPair_preserving hu).measurable hr
  have hx := likelihoodGap_preserving
    (P := (normalVector ι).prod (normalVector ι)) Measure.measurePreserving_swap hs
    (hm.comp measurable_fst)
  have hv := likelihood_preserving measurable_swap hs
  have hh := likelihoodGap_product_right (P := normalVector ι) hv hi
  have ht := likelihoodGap_product_left (P := normalVector ι) (Q := normalVector ι) hq
    (normalMix_integrable hu hi)
  exact ht.symm.trans (he.symm.trans (hx.symm.trans hh))

theorem heatAverage_comp (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t ≤ 1) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    heatAverage s (heatAverage t F) = heatAverage (t*s) F := by
  have hh := cosine_heat_unit (ι := ι) (mul_nonneg ht hs) ((mul_le_of_le_one_left hs ht').trans hs')
  exact normalAverage_comp_lip (cosine_heat_unit ht ht') (cosine_heat_unit hs hs') hh
    (fun _ => (sqrt_mul ht _).symm) hL hf

theorem smoothedCosine_half (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1) (v : ι → ℝ) :
    heatAverage (1/2) (smoothedCosine τ t v) = smoothedCosine τ (t/2) v := by
  have he : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hh := heatAverage_comp (by positivity) (linearCosine_lip hτ (le_refl (∑ i, v i^2)))
    ht ht' (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)
  rw [show t*(1/2)=t/2 by ring] at hh
  exact hh

end FPP3
