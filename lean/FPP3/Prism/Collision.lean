module

public import FPP3.Prism.RecordTest
import Mathlib.Tactic.Linarith

/-!
# Collision probabilities and the exceptional event

The weight of the realized symbol on the good event has expectation equal
to the sum of squared conditional masses. This yields a quantitative loss
when imposing the typical-record upper bound.
-/

@[expose] public section

open MeasureTheory Filter Set

namespace FPP3

variable {Ω ι : Type*} {m m' : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {E : Set Ω}

/-- The sum of the mean squared masses of the good atoms. -/
noncomputable def collisionEnergy [Fintype ι] (P : Measure Ω) (m : MeasurableSpace Ω)
    (D : Ω → ι) (E : Set Ω) : ℝ :=
  ∑ i, ∫ ω, (@symbolMass Ω ι mΩ P m D E i ω) ^ 2 ∂P

theorem integral_sq_eventMass (hm : m ≤ mΩ) (hE : MeasurableSet E) :
    (∫ ω, eventMass P m E ω ^ 2 ∂P) = ∫ ω in E, eventMass P m E ω ∂P := by
  rw [← integral_indicator hE, ← eventMass_pairing (F := eventMass P m E) hm hE integrable_condExp
    stronglyMeasurable_condExp.aestronglyMeasurable]
  simp only [sq]

theorem eventMass_memLp (hm : m ≤ mΩ) (hE : MeasurableSet E) :
    MemLp (eventMass P m E) 2 P := by
  refine MemLp.of_bound integrable_condExp.aestronglyMeasurable 1 ?_
  filter_upwards [eventMass_nonneg (P := P) (m := m) (E := E),
    eventMass_le_one (P := P) hm hE] with ω hl hu
  rw [Real.norm_eq_abs, abs_of_nonneg hl]
  exact hu

theorem eventMass_energy_mono (hmm : m ≤ m') (hm' : m' ≤ mΩ)
    (hE : MeasurableSet E) :
    (∫ ω, eventMass P m E ω ^ 2 ∂P) ≤ ∫ ω, eventMass P m' E ω ^ 2 ∂P := by
  have hm := hmm.trans hm'
  have h₁ := eventMass_memLp (P := P) hm hE
  have h₂ := eventMass_memLp (P := P) hm' hE
  have hmp : AEStronglyMeasurable[m'] (eventMass P m E) P :=
    (stronglyMeasurable_condExp.mono hmm).aestronglyMeasurable
  have hx : (∫ ω, eventMass P m' E ω * eventMass P m E ω ∂P) =
      ∫ ω, eventMass P m E ω ^ 2 ∂P := by
    rw [eventMass_pairing (F := eventMass P m E) hm' hE integrable_condExp hmp, integral_indicator hE,
      integral_sq_eventMass hm hE]
  have hi : Integrable (fun ω => eventMass P m' E ω * eventMass P m E ω) P :=
    h₂.integrable_mul h₁
  have h : (∫ ω, 2 * (eventMass P m' E ω * eventMass P m E ω) ∂P) ≤
      ∫ ω, eventMass P m' E ω ^ 2 + eventMass P m E ω ^ 2 ∂P :=
    integral_mono (hi.const_mul 2) (h₂.integrable_sq.add h₁.integrable_sq)
      (fun ω => by
        nlinarith [sq_nonneg (eventMass P m' E ω - eventMass P m E ω)])
  rw [integral_const_mul, hx, integral_add h₂.integrable_sq h₁.integrable_sq] at h
  linarith

variable [Fintype ι] {D : Ω → ι}

theorem collisionEnergy_mono (hmm : m ≤ m') (hm' : m' ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hE : MeasurableSet E) :
    collisionEnergy P m D E ≤ collisionEnergy P m' D E :=
  Finset.sum_le_sum fun i _ => eventMass_energy_mono hmm hm' (hE.inter (hd i))

omit [IsProbabilityMeasure P] in
theorem measurable_selected {F : ι → Ω → ℝ} (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hf : ∀ i, Measurable (F i)) : Measurable fun ω => F (D ω) ω := by
  classical
  have h : (fun ω => F (D ω) ω) = fun ω => ∑ i, {x | D x = i}.indicator (F i) ω := by
    ext ω
    simp [indicator]
  rw [h]
  exact Finset.measurable_sum _ fun i _ => (hf i).indicator (hd i)

theorem collisionEnergy_eq (hm : m ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hE : MeasurableSet E) :
    collisionEnergy P m D E = ∫ ω in E, symbolMass P m D E (D ω) ω ∂P := by
  classical
  let f := fun i => (E ∩ {ω | D ω = i}).indicator (symbolMass P m D E i)
  have hi (i) : Integrable (f i) P := integrable_condExp.indicator (hE.inter (hd i))
  have hs : (fun ω => ∑ i, f i ω) = E.indicator (fun ω => symbolMass P m D E (D ω) ω) := by
    ext ω
    by_cases h : ω ∈ E <;> simp [f, indicator, h]
  rw [← integral_indicator hE, ← hs, integral_finsetSum _ (fun i _ => hi i)]
  refine Finset.sum_congr rfl fun i _ => ?_
  unfold f symbolMass
  rw [integral_sq_eventMass hm (hE.inter (hd i)), integral_indicator (hE.inter (hd i))]

/-- Finer positions and a further restriction of the good event can only
reduce the probability of a collision. -/
theorem collisionEnergy_refinement {κ : Type*} [Fintype κ] {F : Set Ω} (y : ι → κ)
    (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hy : ∀ z, MeasurableSet {ω | y (D ω) = z})
    (hF : MeasurableSet F) (hE : MeasurableSet E) (hFE : F ⊆ E) :
    collisionEnergy P m D F ≤ collisionEnergy P m (y ∘ D) E := by
  let X := fun ω => symbolMass P m D F (D ω) ω
  let Y := fun ω => symbolMass P m (y ∘ D) E (y (D ω)) ω
  have hi : Integrable X P := integrable_selected hd fun _ => integrable_condExp
  have hj : Integrable Y P := integrable_selected (D := y ∘ D) hy fun _ => integrable_condExp
  have hY : 0 ≤ᵐ[P] Y := by
    have hu : ∀ᵐ ω ∂P, ∀ i, 0 ≤ symbolMass P m (y ∘ D) E i ω :=
      eventually_all.mpr fun _ => eventMass_nonneg
    exact hu.mono fun ω h => h (y (D ω))
  have hl : ∀ᵐ ω ∂P, ∀ i, symbolMass P m D F i ω ≤ symbolMass P m (y ∘ D) E (y i) ω :=
    eventually_all.mpr fun i => eventMass_mono (hF.inter (hd i)) (hE.inter (hy (y i)))
      (fun ω h => ⟨hFE h.1, congrArg y (show D ω = i from h.2)⟩)
  rw [collisionEnergy_eq hm hd hF, collisionEnergy_eq (D := y ∘ D) hm hy hE]
  exact (setIntegral_mono_ae hi.integrableOn hj.integrableOn
    (hl.mono fun ω h => h (D ω))).trans
      (setIntegral_mono_set hj.integrableOn (ae_restrict_of_ae hY) (Eventually.of_forall hFE))

/-- Restricting to the good outcomes where the realized mass is at most
α costs at most the collision energy divided by α. -/
theorem exists_capped_event {α : ℝ} (hα : 0 < α) (hm : m ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hE : MeasurableSet E) :
    ∃ F : Set Ω, MeasurableSet F ∧ F ⊆ E ∧
      P.real (E \ F) ≤ collisionEnergy P m D E / α ∧
      ∀ᵐ ω ∂P, ω ∈ F → symbolMass P m D F (D ω) ω ≤ α := by
  let X := fun ω => symbolMass P m D E (D ω) ω
  have hmX : Measurable X := measurable_selected hd fun _ =>
    (stronglyMeasurable_condExp.mono hm).measurable
  have hiX : Integrable X P := integrable_selected hd fun _ => integrable_condExp
  have hX : 0 ≤ᵐ[P] X := by
    have hu : ∀ᵐ ω ∂P, ∀ i, 0 ≤ symbolMass P m D E i ω :=
      eventually_all.mpr fun _ => eventMass_nonneg
    exact hu.mono fun ω h => h (D ω)
  let F := E ∩ {ω | X ω ≤ α}
  have hF : MeasurableSet F := hE.inter (measurableSet_le hmX measurable_const)
  have hFE : F ⊆ E := inter_subset_left
  refine ⟨F, hF, hFE, ?_, ?_⟩
  · rw [le_div_iff₀ hα, collisionEnergy_eq hm hd hE]
    have hb := setIntegral_ge_of_const_le (f := X) (c := α) (hE.diff hF) (measure_ne_top P _)
      (fun ω h => le_of_not_ge fun hω => h.2 ⟨h.1, hω⟩) hiX.integrableOn
    rw [smul_eq_mul] at hb
    exact hb.trans (setIntegral_mono_set hiX.integrableOn (ae_restrict_of_ae hX)
      (Eventually.of_forall fun _ h => h.1))
  · have hu : ∀ᵐ ω ∂P, ∀ i, symbolMass P m D F i ω ≤ symbolMass P m D E i ω :=
      eventually_all.mpr fun i => eventMass_mono (hF.inter (hd i)) (hE.inter (hd i))
        (fun _ h => ⟨hFE h.1, h.2⟩)
    exact hu.mono fun ω h hω => (h (D ω)).trans hω.2

end FPP3
