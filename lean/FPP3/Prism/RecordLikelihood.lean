module

public import FPP3.Prism.InformationTransport

/-!
# A bounded version of the conditional record likelihood

The clamping only changes a null set. All pointwise Gaussian bridge
estimates then apply at every state and on every innovation fiber.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω Γ β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] [mΓ : MeasurableSpace Γ]
  {P : Measure Ω} {Q : Measure Γ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
  {D : Ω → β}

noncomputable def recordLikelihood (P : Measure Ω) (m : MeasurableSpace Ω)
    (D : Ω → β) (i : β) (x : Ω) : ℝ :=
  min 1 (max 0 (@eventMass Ω mΩ P m {ω | D ω = i} x))

omit [IsProbabilityMeasure P] in
theorem recordLikelihood_unit (hm : m ≤ mΩ) (i : β) :
    UnitLikelihood (recordLikelihood P m D i) := by
  refine ⟨?_,fun _ => ⟨le_min zero_le_one (le_max_left _ _),min_le_left _ _⟩⟩
  have he : Measurable[m] (eventMass P m {ω | D ω = i}) :=
    stronglyMeasurable_condExp.measurable
  exact measurable_const.min (measurable_const.max (he.mono hm le_rfl))

theorem recordLikelihood_ae (hm : m ≤ mΩ) (i : β) (hd : MeasurableSet {ω | D ω = i}) :
    recordLikelihood P m D i =ᵐ[P] eventMass P m {ω | D ω = i} := by
  filter_upwards [eventMass_nonneg (m := m) (P := P) (E := {ω | D ω = i}),
    eventMass_le_one (P := P) hm hd] with x hx hx'
  rw [recordLikelihood,max_eq_right hx,min_eq_right hx']

variable [Fintype β]

theorem recordLikelihood_total (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i}) :
    (∑ i, ∫ x, recordLikelihood P m D i x ∂P) = 1 := by
  have hh (i : β) : (∫ x, recordLikelihood P m D i x ∂P) =
      ∫ x, symbolMass P m D univ i x ∂P := by
    simp only [symbolMass,univ_inter]
    exact integral_congr_ae (recordLikelihood_ae hm i (hd i))
  simp_rw [hh]
  rw [symbolMass_total hm hd MeasurableSet.univ,probReal_univ]

theorem recordLikelihood_information (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i}) :
    (∑ i, atomInformation P (recordLikelihood P m D i)) =
      recordInformation P (symbolMass P m D univ) := by
  unfold recordInformation
  refine Finset.sum_congr rfl fun i _ => ?_
  have he := recordLikelihood_ae (P := P) hm i (hd i)
  simp only [atomInformation,symbolMass,univ_inter,integral_congr_ae he]
  exact congrArg (fun x => x - (∫ x, eventMass P m {ω | D ω = i} x ∂P) *
    log (∫ x, eventMass P m {ω | D ω = i} x ∂P))
    (integral_congr_ae (he.mono fun _ h => congrArg (fun x => x * log x) h))

end FPP3
