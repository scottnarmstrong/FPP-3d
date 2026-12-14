module

public import FPP3.Prism.NormalLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regression in a two-step Gaussian reconstruction

Pulling a first moment through the orthogonal involution gives
the two innovation coefficients. The complementary direction
has mean zero even with the terminal weight.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {q : (ι → ℝ) → ℝ}
variable {a b : ℝ}

theorem regression_integral (hq : UnitLikelihood q) (i : ι) (a b : ℝ) :
    (∫ z, q z.1 * (a*z.1 i + b*z.2 i) ∂normalPairLaw ι) = a * normalFirst q i := by
  let G := normalVector ι
  have hm := likelihood_preserving (measurable_fst (β := ι → ℝ)) hq
  have hi := likelihood_mul_integrable hm
    ((((normal_coordinate_integrable i).comp_fst G).const_mul a).add
      (((normal_coordinate_integrable i).comp_snd G).const_mul b))
  simp only [Function.comp_def,Pi.add_apply,G] at hi
  rw [normalPairLaw,integral_prod _ hi]
  have he (x : ι → ℝ) :
      (∫ y, q x * (a*x i + b*y i) ∂normalVector ι) = a * (q x*x i) := by
    rw [integral_const_mul,integral_add (integrable_const _)
      ((normal_coordinate_integrable i).const_mul b),integral_const,probReal_univ,one_smul,
      integral_const_mul,normal_coordinate_zero]
    ring
  simp_rw [he]
  rw [integral_const_mul,normalFirst]

theorem mixNormals_first (hq : UnitLikelihood q) (i : ι) (h : a^2+b^2 = 1) :
    (∫ z, q (mixNormals a b z.1 z.2) * z.1 i ∂normalPairLaw ι) =
      a * normalFirst q i := by
  let F := fun z : (ι → ℝ) × (ι → ℝ) => q (mixNormals a b z.1 z.2) * z.1 i
  have hm : Measurable F := (hq.1.comp (mixNormals_preserving ι h).measurable).mul
    ((measurable_pi_apply i).comp measurable_fst)
  have he : ∀ _i : ι, a^2 + b^2 = 1 := fun _ => h
  refine (preserving_integral_real (normalPair_preserving he) hm).symm.trans ?_
  refine Eq.trans ?_ (regression_integral hq i a b)
  refine integral_congr_ae (ae_of_all _ fun z => ?_)
  have hz := congrArg Prod.fst (normalPair_involution he z)
  exact congrArg (fun x => q x * (a*z.1 i + b*z.2 i)) hz

theorem mixNormals_second (hq : UnitLikelihood q) (i : ι) (h : a^2+b^2 = 1) :
    (∫ z, q (mixNormals a b z.1 z.2) * z.2 i ∂normalPairLaw ι) =
      b * normalFirst q i := by
  let F := fun z : (ι → ℝ) × (ι → ℝ) => q (mixNormals a b z.1 z.2) * z.2 i
  have hm : Measurable F := (hq.1.comp (mixNormals_preserving ι h).measurable).mul
    ((measurable_pi_apply i).comp measurable_snd)
  have he : ∀ _i : ι, a^2 + b^2 = 1 := fun _ => h
  refine (preserving_integral_real (normalPair_preserving he) hm).symm.trans ?_
  refine Eq.trans ?_ (regression_integral hq i b (-a))
  refine integral_congr_ae (ae_of_all _ fun z => ?_)
  have hz := congrArg Prod.fst (normalPair_involution he z)
  simp only [neg_mul,← sub_eq_add_neg]
  exact congrArg (fun x => q x * (b*z.1 i - a*z.2 i)) hz

end FPP3
