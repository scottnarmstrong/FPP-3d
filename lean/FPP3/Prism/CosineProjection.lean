module

public import FPP3.Prism.CosineTaylor
public import FPP3.Prism.FirstProjection
public import FPP3.Prism.CameronMartin
public import FPP3.Prism.GaussianTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cosine loss of a Gaussian linear form
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {X Y : Ω → ℝ}

theorem normalLinear_hasLaw (v : ι → ℝ) :
    HasLaw (normalLinear v) (gaussianReal 0 (∑ i, v i^2).toNNReal) (normalVector ι) := by
  refine centered_gaussian_of_mgf (normal_projection_memLp v).aestronglyMeasurable.aemeasurable
    (fun t => ?_)
  rw [coe_toNNReal _ (Finset.sum_nonneg fun _ _ => sq_nonneg _),mul_comm _ (t^2)]
  exact (projection_exponential v t).2

theorem normalLinear_cosineLoss (τ : ℝ) (v : ι → ℝ) :
    (∫ x, cosineLoss τ (normalLinear v x) ∂normalVector ι) = gaussianCorrection τ (∑ i, v i^2) := by
  have hh := integral_gaussian_gap (normalLinear_hasLaw v) τ
  rw [coe_toNNReal _ (Finset.sum_nonneg fun _ _ => sq_nonneg _)] at hh
  exact hh

theorem integrable_cosineLoss [IsFiniteMeasure P] (hX : MemLp X 2 P) (τ : ℝ) :
    Integrable (fun w => cosineLoss τ (X w)) P :=
  hX.integrable_sq.sub (integrable_cosineTest hX.aestronglyMeasurable.aemeasurable τ)

theorem integrable_cosineLossSlope_mul (hτ : 0 < τ) (hX : MemLp X 2 P) (hY : MemLp Y 2 P) :
    Integrable (fun w => cosineLossSlope τ (X w) * Y w) P := by
  have hc : Continuous (cosineLossSlope τ) := by unfold cosineLossSlope; fun_prop
  refine ((hX.integrable_mul hY).abs.const_mul (4:ℝ)).mono'
    ((hc.comp_aestronglyMeasurable hX.aestronglyMeasurable).mul hY.aestronglyMeasurable)
    (ae_of_all _ fun w => ?_)
  simp only [Real.norm_eq_abs,abs_mul,Pi.mul_apply]
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (cosineLossSlope_bound hτ _) (abs_nonneg _)

end FPP3
