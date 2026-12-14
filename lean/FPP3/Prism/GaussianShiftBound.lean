module

public import FPP3.Prism.TiltMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Total variation control under deterministic translations
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}

theorem integral_product_cauchy {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F G : Ω → ℝ} (hf : MemLp F 2 P) (hg : MemLp G 2 P) :
    |∫ x, F x * G x ∂P| ≤ √(∫ x, F x^2 ∂P) * √(∫ x, G x^2 ∂P) := by
  have hc : Real.HolderConjugate 2 2 := Real.holderConjugate_iff.mpr
    ⟨by norm_num,by norm_num⟩
  have hh := integral_mul_norm_le_Lp_mul_Lq hc
    (f := F) (g := G) (μ := P) (by simpa using hf) (by simpa using hg)
  refine abs_integral_le_integral_abs.trans ?_
  simpa only [Real.norm_eq_abs,abs_mul,rpow_two,sq_abs,sqrt_eq_rpow] using hh

theorem normalTilt_centered_memLp (v : ι → ℝ) :
    MemLp (fun x => normalTilt v x-1) 2 (normalVector ι) :=
  (normalTilt_memLp v).sub (memLp_const 1)

theorem normalTilt_centered_bound (hv : (∑ i, v i^2) ≤ 1) :
    √(∫ x, (normalTilt v x-1)^2 ∂normalVector ι) ≤ 2*√(∑ i, v i^2) := by
  have hh : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have he := (abs_le.mp (abs_exp_sub_one_le (by rwa [abs_of_nonneg hh] : |(∑ i, v i^2)| ≤ 1))).2
  rw [normalTilt_variance,sqrt_le_iff]
  refine ⟨by positivity,?_⟩
  rw [mul_pow,sq_sqrt hh]
  rw [abs_of_nonneg hh] at he
  linarith only [he,hh]

theorem normalVector_shift_small (hv : (∑ i, v i^2) ≤ 1)
    (hf : MemLp F 2 (normalVector ι)) :
    |(∫ x, F (x+v) ∂normalVector ι) - (∫ x, F x ∂normalVector ι)| ≤
      2*√(∑ i, v i^2) * √(∫ x, F x^2 ∂normalVector ι) := by
  have hi : Integrable (fun x => normalTilt v x * F x) (normalVector ι) :=
    (normalTilt_memLp v).integrable_mul hf
  have hh := integral_product_cauchy (normalTilt_centered_memLp v) hf
  simp only [sub_mul,one_mul] at hh
  rw [integral_sub hi (hf.integrable (by norm_num))] at hh
  rw [normalVector_translation]
  exact hh.trans (mul_le_mul_of_nonneg_right (normalTilt_centered_bound hv) (sqrt_nonneg _))

theorem normalVector_shift_bounded (hv : (∑ i, v i^2) ≤ 1)
    (hf : Measurable F) (hb : ∀ x, |F x| ≤ R) :
    |(∫ x, F (x+v) ∂normalVector ι) - (∫ x, F x ∂normalVector ι)| ≤
      2*√(∑ i, v i^2) * R := by
  have hi : Integrable (fun x => F x^2) (normalVector ι) := by
    refine Integrable.of_bound (hf.pow_const _).aestronglyMeasurable (R^2)
      (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _),← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) (hb x) _
  have hh := normalVector_shift_small hv
    ((memLp_two_iff_integrable_sq hf.aestronglyMeasurable).mpr hi)
  refine hh.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
  rw [sqrt_le_iff]
  refine ⟨(abs_nonneg _).trans (hb 0),?_⟩
  have he := integral_mono hi (integrable_const (R^2)) (fun x => by
    rw [← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) (hb x) _)
  simpa only [integral_const,probReal_univ,one_smul] using he

end FPP3
