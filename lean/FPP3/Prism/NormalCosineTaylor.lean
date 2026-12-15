module

public import FPP3.Prism.CosineProjection
public import FPP3.Prism.LinearTail
public import FPP3.Prism.NormalPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A signed Taylor estimate for a Gaussian innovation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}

noncomputable def normalLossPair (τ : ℝ) (v : ι → ℝ) (G : (ι → ℝ) → ℝ) : ℝ :=
  ∫ x, cosineLossSlope τ (normalLinear v x) * G x ∂normalVector ι

theorem normal_cosine_taylor (hτ : 0 < τ) (hf : MemLp F 2 (normalVector ι))
    (hL : 0 ≤ L) (hg : EuclideanLipSq L G) (he : ∀ x, F x = normalLinear v x + G x) :
    |(∫ x, F x^2 ∂normalVector ι) - (∫ x, cosineTest τ (F x) ∂normalVector ι) -
      gaussianCorrection τ (∑ i, v i^2) - normalLossPair τ v G| ≤
      4*(∫ x, linearTail G v τ x ∂normalVector ι) + (2/τ^2)*(∫ x, G x^4 ∂normalVector ι) := by
  let A := normalLinear v
  have ha : MemLp A 2 (normalVector ι) := normal_projection_memLp v
  have hi := integrable_cosineLossSlope_mul hτ ha (euclideanLipSq_memLp hL hg)
  have hj := integrable_cosineLoss hf τ
  have hh := integrable_cosineLoss ha τ
  have hs : Integrable (fun x => cosineLoss τ (F x) - cosineLoss τ (A x)) (normalVector ι) := hj.sub hh
  have hx := (linearTail_integrable hL hg v τ).const_mul (4:ℝ)
  have hy := (euclideanLipSq_pow hL hg 4).const_mul (2/τ^2)
  have hd : (∫ x, F x^2 ∂normalVector ι) - (∫ x, cosineTest τ (F x) ∂normalVector ι) =
      ∫ x, cosineLoss τ (F x) ∂normalVector ι :=
    (integral_sub hf.integrable_sq (integrable_cosineTest hf.aestronglyMeasurable.aemeasurable τ)).symm
  rw [hd,← normalLinear_cosineLoss,normalLossPair,← integral_sub hj hh,
    ← integral_sub hs hi,← integral_const_mul,← integral_const_mul,← integral_add hx hy]
  refine abs_integral_le_integral_abs.trans (integral_mono ((hj.sub hh).sub hi).abs
    (hx.add hy) fun x => ?_)
  dsimp only [Pi.sub_apply,Pi.add_apply,A]
  rw [he x]
  exact cosineLoss_taylor hτ _ _

end FPP3
