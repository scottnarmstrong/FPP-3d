module

public import FPP3.Prism.SteinProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Centering, evenness and orthogonality of the Stein test
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}


theorem normalStein_centered (u t : ℝ) (v : ι → ℝ) :
    (∫ x, normalStein u t v x ∂normalVector ι) = 0 := by
  let V := ∑ i, v i^2
  have hh : (∫ x, cos (t * normalLinear v x) ∂normalVector ι) = exp (-V*t^2/2) := by
    refine ((normalLinear_hasLaw v).integral_comp (f := fun x => cos (t*x))
      (by fun_prop)).trans ?_
    rw [integral_cos_centered_gaussian,coe_toNNReal _ (linearNormSq_nonneg v)]
  have hi : Integrable (fun x => cos (t * normalLinear v x)) (normalVector ι) :=
    integrable_cos_comp ((testMoments_linear v).1.aemeasurable.const_mul t)
  unfold normalStein steinKernel
  rw [integral_sub (hi.const_mul _) (integrable_const _),integral_const_mul,hh,
    integral_const,probReal_univ,one_smul,steinWeight,steinWeight,← exp_add]
  refine sub_eq_zero.mpr (congrArg exp ?_)
  unfold V
  ring

theorem normalVector_reflection (hm : Measurable F) :
    (∫ x, F (-x) ∂normalVector ι) = ∫ x, F x ∂normalVector ι := by
  have hh := normalMix_integral (a := -1) (b := 0)
    (fun i => by simp) hm
  simpa only [normalMix,normalPairLaw,neg_mul,one_mul,zero_mul,add_zero,
    integral_fun_fst (μ := normalVector ι) (ν := normalVector ι) (fun x => F (-x)),probReal_univ,one_smul] using hh

theorem normalStein_linear (ht : t ∈ Icc 0 u) (v w : ι → ℝ) :
    (∫ x, normalStein u t v x * normalLinear w x ∂normalVector ι) = 0 := by
  have he (v x : ι → ℝ) : normalLinear v (-x) = -normalLinear v x := by
    simp [normalLinear,Finset.sum_neg_distrib]
  have hs (x : ι → ℝ) : normalStein u t v (-x) = normalStein u t v x := by
    simp only [normalStein,steinKernel,he,mul_neg,cos_neg]
  have hh := normalVector_reflection (F := fun x => normalStein u t v x * normalLinear w x)
    ((bounded_normalStein ht v).1.mul (testMoments_linear w).1)
  simp_rw [hs,he,mul_neg,integral_neg] at hh
  linarith only [hh]

theorem normalVector_separate (hf : Measurable F) (hg : Measurable G)
    (hs : DependsOn F S) (ht : DependsOn G Sᶜ) :
    (∫ x, F x * G x ∂normalVector ι) =
      (∫ x, F x ∂normalVector ι) * (∫ y, G y ∂normalVector ι) := by
  have he (x y : ι → ℝ) : F (gaussianSplice S x y) = F x :=
    hs fun _ hi => gaussianSplice_left hi _ _
  rw [← gaussianSplice_integral S (F := fun x => F x * G x) (hf.mul hg)]
  simp only [he,dependsOn_splice_disjoint ht disjoint_compl_left,normalPairLaw]
  rw [integral_prod_mul (f := F) (g := G)]

end FPP3
