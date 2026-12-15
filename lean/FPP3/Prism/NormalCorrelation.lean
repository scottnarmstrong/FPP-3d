module

public import FPP3.Prism.ThreeNormals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite Gaussian correlation function and its endpoint values
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

noncomputable def normalCorrelation (q F : (ι → ℝ) → ℝ) (t : ℝ) : ℝ :=
  ∫ z, q z.1 * F (mixNormals t (√(1-t^2)) z.1 z.2) ∂normalPairLaw ι

theorem bounded_integrable_real {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {g : Ω → ℝ} (hg : Measurable g) (hb : ∀ x, |g x| ≤ M) :
    Integrable g P :=
  Integrable.of_bound hg.aestronglyMeasurable M
    (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hb _)

theorem bounded_product_integrable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {g f : Ω → ℝ} (hg : Measurable g) (hb : ∀ x, |g x| ≤ M)
    (hf : Measurable f) (hr : ∀ x, |f x| ≤ R) :
    Integrable (fun x => g x * f x) P := by
  refine bounded_integrable_real (hg.mul hf) (M := M*R) fun x => ?_
  rw [abs_mul]
  exact mul_le_mul (hb x) (hr x) (abs_nonneg _) ((abs_nonneg _).trans (hb x))

theorem normalCorrelation_integrable (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R) (t : ℝ) :
    Integrable (fun z => q z.1 * F (mixNormals t (√(1-t^2)) z.1 z.2)) (normalPairLaw ι) :=
  bounded_product_integrable (hq.comp measurable_fst) (fun _ => hb _)
    (hf.comp (by unfold mixNormals; fun_prop)) (fun _ => hr _)

theorem normalCorrelation_three (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R)
    (hab : a^2+b^2 = 1) (hac : a^2 + c^2 + d^2 = 1)
    (ht : a^2 + b*c = t) (ht' : t^2 < 1) :
    normalCorrelation q F t = ∫ z, q (mixNormals a b z.1 z.2) *
      (∫ v, F (a • z.1 + c • z.2 + d • v) ∂normalVector ι) ∂normalPairLaw ι := by
  have hm : Measurable (fun z : (ι → ℝ) × (ι → ℝ) =>
      q z.1 * F (mixNormals t (√(1-t^2)) z.1 z.2)) :=
    (hq.comp measurable_fst).mul (hf.comp (by unfold mixNormals; fun_prop))
  have he := third_normal_preserving ι hab hac ht ht'
  have hu := preserving_integral_real he hm
  have hi := (he.integrable_comp hm.aestronglyMeasurable).mpr (normalCorrelation_integrable hq hb hf hr t)
  simp only [Function.comp_def,third_normal_identity hab ht ht'] at hu hi
  rw [normalCorrelation,← hu,integral_prod _ hi]
  exact integral_congr_ae (ae_of_all _ fun z => by dsimp only; rw [integral_const_mul])

theorem normalCorrelation_zero (q F : (ι → ℝ) → ℝ) :
    normalCorrelation q F 0 =
      (∫ x, q x ∂normalVector ι) * (∫ x, F x ∂normalVector ι) := by
  simp only [normalCorrelation,zero_pow (show 2 ≠ 0 by decide),sub_zero,sqrt_one,
    mixNormals,zero_smul,one_smul,zero_add,normalPairLaw]
  exact integral_prod_mul _ _

theorem normalCorrelation_one (q F : (ι → ℝ) → ℝ) :
    normalCorrelation q F 1 = ∫ x, q x * F x ∂normalVector ι := by
  simp only [normalCorrelation,one_pow,sub_self,sqrt_zero,mixNormals,
    zero_smul,one_smul,add_zero,normalPairLaw]
  rw [integral_fun_fst (μ := normalVector ι) (ν := normalVector ι) (fun x => q x * F x),
    probReal_univ,one_smul]

end FPP3
