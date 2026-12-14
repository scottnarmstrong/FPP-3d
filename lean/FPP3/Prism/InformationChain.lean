module

public import FPP3.Prism.LikelihoodGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Chain identities at one record atom

Splitting off a new block decomposes both information and the
expectation discrepancy by ordinary Fubini identities. Every term
is already weighted by its record mass.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
  {P : Measure Ω} {Q : Measure Γ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
  {q : Ω → ℝ}

noncomputable def projectInput (Q : Measure Γ) (F : Ω × Γ → ℝ) (x : Ω) : ℝ :=
  ∫ y, F (x,y) ∂Q

theorem likelihood_preserving {f : Γ → Ω} (hf : Measurable f) (hq : UnitLikelihood q) :
    UnitLikelihood (q ∘ f) :=
  ⟨hq.1.comp hf,fun _ => hq.2 _⟩

omit [IsProbabilityMeasure P] [IsProbabilityMeasure Q] in
theorem atomInformation_preserving {f : Γ → Ω} (hf : MeasurePreserving f Q P)
    (hq : UnitLikelihood q) : atomInformation Q (q ∘ f) = atomInformation P q := by
  have hh : Measurable (fun x => q x * log (q x)) := hq.1.mul hq.1.log
  unfold atomInformation
  simp only [Function.comp_apply]
  rw [preserving_integral_real hf hh,preserving_integral_real hf hq.1]

omit [IsProbabilityMeasure P] [IsProbabilityMeasure Q] in
theorem likelihoodGap_preserving {f : Γ → Ω} (hf : MeasurePreserving f Q P)
    (hq : UnitLikelihood q) {F : Ω → ℝ} (hm : Measurable F) :
    likelihoodGap Q (q ∘ f) (F ∘ f) = likelihoodGap P q F := by
  unfold likelihoodGap
  simp only [Function.comp_apply]
  rw [preserving_integral_real hf (G := fun x => q x * F x) (hq.1.mul hm),preserving_integral_real hf hq.1,
    preserving_integral_real hf hm]

variable {q F : Ω × Γ → ℝ}

theorem projected_likelihood (Q : Measure Γ) [IsProbabilityMeasure Q] (hq : UnitLikelihood q) :
    UnitLikelihood (projectInput Q q) :=
  ⟨hq.1.stronglyMeasurable.integral_prod_right'.measurable,
    fun x => likelihood_integral_bounds (P := Q)
      (likelihood_preserving (measurable_prodMk_left (x := x)) hq)⟩

theorem integrable_slice_information (hq : UnitLikelihood q) :
    Integrable (fun x => atomInformation Q (fun y => q (x,y))) P := by
  have he := projected_likelihood Q hq
  have hi := integrable_unit_mul_log (P := P.prod Q) hq.1.aemeasurable (ae_of_all _ hq.2)
  exact hi.integral_prod_left.sub
    (integrable_unit_mul_log he.1.aemeasurable (ae_of_all _ he.2))

theorem atomInformation_chain (hq : UnitLikelihood q) :
    atomInformation (P.prod Q) q = atomInformation P (projectInput Q q) +
      ∫ x, atomInformation Q (fun y => q (x,y)) ∂P := by
  have he := projected_likelihood Q hq
  have hi := integrable_unit_mul_log (P := P.prod Q) hq.1.aemeasurable (ae_of_all _ hq.2)
  have hj := integrable_unit_mul_log (P := P) he.1.aemeasurable (ae_of_all _ he.2)
  unfold projectInput at hj
  simp only [atomInformation,projectInput]
  rw [integral_prod _ hi,integral_prod _ (likelihood_integrable hq),
    integral_sub hi.integral_prod_left hj]
  ring

omit [IsProbabilityMeasure P] in
theorem integrable_slice_gap (hq : UnitLikelihood q) (hi : Integrable F (P.prod Q)) :
    Integrable (fun x => likelihoodGap Q (fun y => q (x,y)) (fun y => F (x,y))) P :=
  (likelihood_mul_integrable hq hi).integral_prod_left.sub
    (likelihood_mul_integrable (projected_likelihood Q hq) hi.integral_prod_left)

theorem likelihoodGap_chain (hq : UnitLikelihood q) (hi : Integrable F (P.prod Q)) :
    likelihoodGap (P.prod Q) q F = likelihoodGap P (projectInput Q q) (projectInput Q F) +
      ∫ x, likelihoodGap Q (fun y => q (x,y)) (fun y => F (x,y)) ∂P := by
  have hj := likelihood_mul_integrable hq hi
  have hk := likelihood_mul_integrable (projected_likelihood Q hq) hi.integral_prod_left
  unfold projectInput at hk
  simp only [likelihoodGap,projectInput]
  rw [integral_prod _ hj,integral_prod _ (likelihood_integrable hq),integral_prod _ hi,
    integral_sub hj.integral_prod_left hk]
  ring

end FPP3
