module

public import FPP3.Prism.RecordTest
public import FPP3.Prism.GaussianConcentration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Unnormalized estimates for a record atom

Keeping the joint likelihood unnormalized permits zero conditional
mass. Its integral is the mass of the selected atom. Its entropy
measures information relative to just that mass.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
  {P : Measure Ω} {Q : Measure Γ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
  {q : Ω → ℝ}

def UnitLikelihood (q : Ω → ℝ) : Prop := Measurable q ∧ ∀ x, 0 ≤ q x ∧ q x ≤ 1

noncomputable def atomInformation (P : Measure Ω) (q : Ω → ℝ) : ℝ :=
  (∫ x, q x * log (q x) ∂P) - (∫ x, q x ∂P) * log (∫ x, q x ∂P)

noncomputable def likelihoodGap (P : Measure Ω) (q F : Ω → ℝ) : ℝ :=
  (∫ x, q x * F x ∂P) - (∫ x, q x ∂P) * (∫ x, F x ∂P)

theorem likelihood_integrable (hq : UnitLikelihood q) : Integrable q P := by
  refine Integrable.of_bound hq.1.aestronglyMeasurable 1 (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (hq.2 x).1]
  exact (hq.2 x).2

omit [IsProbabilityMeasure P] in
theorem likelihood_mul_integrable (hq : UnitLikelihood q) {F : Ω → ℝ}
    (hi : Integrable F P) : Integrable (fun x => q x * F x) P := by
  refine hi.bdd_mul hq.1.aestronglyMeasurable (c := 1) (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (hq.2 x).1]
  exact (hq.2 x).2

theorem likelihood_integral_bounds (hq : UnitLikelihood q) :
    0 ≤ (∫ x, q x ∂P) ∧ (∫ x, q x ∂P) ≤ 1 := by
  have he := integral_mono (likelihood_integrable (P := P) hq) (integrable_const 1)
    fun x => (hq.2 x).2
  exact ⟨integral_nonneg (fun x => (hq.2 x).1),by simpa using he⟩

theorem atomInformation_nonneg (hq : UnitLikelihood q) : 0 ≤ atomInformation P q := by
  have he := atom_exponential_test (P := P) (F := fun _ => 0)
    (likelihood_integrable hq) (ae_of_all _ hq.2) (integrable_const _)
    (integrable_const _) (by simp)
  simpa only [atomInformation,mul_zero,integral_zero] using he

theorem likelihood_gap_test (hq : UnitLikelihood q) {F : Ω → ℝ}
    (hi : Integrable F P) {t v : ℝ} (ht : 0 < t)
    (he : Integrable (fun x => exp (t * (F x - ∫ y, F y ∂P))) P)
    (hu : (∫ x, exp (t * (F x - ∫ y, F y ∂P)) ∂P) ≤ exp v) :
    likelihoodGap P q F ≤ atomInformation P q / t + v / t * ∫ x, q x ∂P := by
  let m := ∫ y, F y ∂P
  let G := fun x => t * (F x - m) - v
  have hg : Integrable G P :=
    ((hi.sub (integrable_const m)).const_mul t).sub (integrable_const v)
  have he' : (fun x => exp (G x)) =
      fun x => exp (t * (F x - m)) / exp v := by
    funext x
    exact exp_sub _ _
  have hh : (∫ x, exp (G x) ∂P) ≤ 1 := by
    rw [he',integral_div]
    exact (div_le_one (exp_pos _)).mpr hu
  have hx : Integrable (fun x => exp (G x)) P := by
    rw [he']
    exact he.div_const _
  have ha := atom_exponential_test (likelihood_integrable hq) (ae_of_all _ hq.2) hg hx hh
  have hb (x : Ω) : q x * G x = t * (q x * F x) - (t*m + v)*q x := by unfold G; ring
  simp_rw [hb] at ha
  rw [integral_sub ((likelihood_mul_integrable hq hi).const_mul _)
    ((likelihood_integrable hq).const_mul _),integral_const_mul,integral_const_mul] at ha
  unfold likelihoodGap atomInformation
  rw [div_mul_eq_mul_div,← add_div,le_div_iff₀ ht]
  unfold m at ha
  linarith only [ha]

theorem gaussian_likelihood_gap {ι : Type*} [Fintype ι] {q F : (ι → ℝ) → ℝ}
    (hq : UnitLikelihood q) {L t : ℝ} (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 < t) :
    likelihoodGap (normalVector ι) q F ≤ atomInformation (normalVector ι) q / t +
      ((π/2)^2 * L * t / 2) * ∫ x, q x ∂normalVector ι := by
  obtain ⟨hi,hh⟩ := normalVector_concentration hL hf t
  refine (likelihood_gap_test hq ((euclideanLipSq_memLp hL hf).integrable (by norm_num))
    ht hi hh).trans_eq ?_
  field_simp

end FPP3
