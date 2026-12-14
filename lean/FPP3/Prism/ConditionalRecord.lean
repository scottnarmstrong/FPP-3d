module

public import FPP3.Prism.Record
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.Basic
import Mathlib.Tactic.Linarith

/-!
# From a typical position bound to information about the medium

The good conditional probability bound is assumed only at the observed
position on good outcomes. First upgrade it to an almost sure bound for
each fixed position. Refinement of a position into several records can
only decrease those conditional probabilities.
-/

@[expose] public section

open MeasureTheory Filter Set Real

namespace FPP3

variable {Ω ι κ : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {E F : Set Ω}

/-- Conditional probability given the observed part of the medium. -/
noncomputable def eventMass (P : Measure Ω) (m : MeasurableSpace Ω) (E : Set Ω) : Ω → ℝ :=
  P[E.indicator (fun _ => (1 : ℝ)) | m]

omit [IsProbabilityMeasure P] in
theorem eventMass_nonneg : ∀ᵐ ω ∂P, 0 ≤ eventMass P m E ω :=
  condExp_nonneg (Eventually.of_forall (indicator_nonneg fun _ _ => zero_le_one))

theorem eventMass_mono (hE : MeasurableSet E) (hF : MeasurableSet F) (h : E ⊆ F) :
    eventMass P m E ≤ᵐ[P] eventMass P m F :=
  condExp_mono ((integrable_const _).indicator hE) ((integrable_const _).indicator hF)
    (Eventually.of_forall (indicator_le_indicator_of_subset h (fun _ => zero_le_one)))

theorem eventMass_univ (hm : m ≤ mΩ) :
    eventMass P m univ = fun _ => 1 := by
  rw [eventMass, indicator_univ, condExp_const hm]

theorem eventMass_le_one (hm : m ≤ mΩ) (hE : MeasurableSet E) :
    ∀ᵐ ω ∂P, eventMass P m E ω ≤ 1 := by
  have h := eventMass_mono (P := P) (m := m) hE MeasurableSet.univ (subset_univ E)
  rwa [eventMass_univ hm] at h

theorem integral_eventMass (hm : m ≤ mΩ) (hE : MeasurableSet E) :
    (∫ ω, eventMass P m E ω ∂P) = P.real E := by
  rw [eventMass, integral_condExp hm, integral_indicator hE, setIntegral_const,
    smul_eq_mul, mul_one]

/-- A conditional probability cannot be large off the event alone. -/
theorem eventMass_le_of_le_on {α : ℝ} (hα : 0 ≤ α) (hm : m ≤ mΩ)
    (hE : MeasurableSet E) (h : ∀ᵐ ω ∂P, ω ∈ E → eventMass P m E ω ≤ α) :
    ∀ᵐ ω ∂P, eventMass P m E ω ≤ α := by
  let B := {ω | α < eventMass P m E ω}
  have hb : MeasurableSet[m] B :=
    measurableSet_lt measurable_const stronglyMeasurable_condExp.measurable
  have hb' : MeasurableSet B := hm _ hb
  have hz : (∫ ω in B, eventMass P m E ω ∂P) = 0 := by
    rw [eventMass, setIntegral_condExp hm ((integrable_const _).indicator hE) hb]
    have hzero : E.indicator (fun _ => (1 : ℝ)) =ᵐ[P.restrict B] 0 := by
      filter_upwards [ae_restrict_mem hb', ae_restrict_of_ae h] with ω hω hω'
      exact indicator_of_notMem (show ω ∉ E from fun he => (hω' he).not_gt hω) _
    rw [integral_congr_ae hzero]
    simp
  have hzero := (integral_eq_zero_iff_of_nonneg_ae
    (ae_restrict_of_ae eventMass_nonneg) integrable_condExp.integrableOn).mp hz
  filter_upwards [(ae_restrict_iff' hb').mp hzero] with ω hω
  by_contra! hgt
  exact hgt.not_ge ((hω hgt).le.trans hα)

variable [Fintype ι] {D : Ω → ι}

/-- Conditional masses of the record restricted to an event. -/
noncomputable def symbolMass (P : Measure Ω) (m : MeasurableSpace Ω) (D : Ω → ι)
    (E : Set Ω) (i : ι) : Ω → ℝ := @eventMass Ω mΩ P m (E ∩ {ω | D ω = i})

theorem symbolMass_sum (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hE : MeasurableSet E) :
    ∀ᵐ ω ∂P, ∑ i, symbolMass P m D E i ω = eventMass P m E ω := by
  classical
  let f := fun i => (E ∩ {ω | D ω = i}).indicator (fun _ => (1 : ℝ))
  have hi (i) : Integrable (f i) P := (integrable_const _).indicator (hE.inter (hd i))
  have hs : ∑ i, f i = E.indicator (fun _ => (1 : ℝ)) := by
    ext ω
    rw [Finset.sum_apply]
    by_cases h : ω ∈ E
    · simp [f, indicator, h]
    · simp [f, indicator, h]
  have hx := condExp_finsetSum (s := Finset.univ) (fun i _ => hi i) m
  rw [hs] at hx
  filter_upwards [hx] with ω hω
  rw [Finset.sum_apply] at hω
  exact hω.symm

theorem symbolMass_total (hm : m ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hE : MeasurableSet E) :
    (∑ i, ∫ ω, symbolMass P m D E i ω ∂P) = P.real E := by
  have hi (i) : Integrable (symbolMass P m D E i) P := integrable_condExp
  rw [← integral_finsetSum _ (fun i _ => hi i), integral_congr_ae (symbolMass_sum hd hE),
    integral_eventMass hm hE]

/-- Direct information estimate with a position map y, a finite typical
set S and conditional atom cap α. No bound on bad records is needed. -/
theorem crossing_information {X Y α : ℝ} {S : Finset ι} (y : ι → κ)
    (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hy : ∀ z, MeasurableSet {ω | y (D ω) = z}) (hE : MeasurableSet E)
    (hX : 0 < X) (hY : 0 < Y) (hα : 0 < α)
    (hS : (S.card : ℝ) ≤ X) (hI : (Fintype.card ι : ℝ) ≤ Y)
    (hs : ∀ᵐ ω ∂P, ω ∈ E → D ω ∈ S)
    (hpos : ∀ᵐ ω ∂P, ω ∈ E →
      eventMass P m (E ∩ {x | y (D x) = y (D ω)}) ω ≤ α) :
    recordInformation P (symbolMass P m D univ) ≤ 3 +
      P.real E * log (α * X) + P.real Eᶜ * log Y := by
  rw [probReal_compl_eq_one_sub hE, ← symbolMass_total hm hd hE]
  refine recordInformation_bound (q := symbolMass P m D E) S hX hY hα hS hI
    (fun _ => integrable_condExp) (fun _ => integrable_condExp) ?_ ?_ ?_
  · simpa only [eventMass_univ hm] using symbolMass_sum (P := P) (m := m) hd MeasurableSet.univ
  · intro i
    have hgood := hE.inter (hd i)
    have hfull := MeasurableSet.univ.inter (hd i)
    have hcoarse := hE.inter (hy (y i))
    have hbound : ∀ᵐ ω ∂P, eventMass P m (E ∩ {x | y (D x) = y i}) ω ≤ α := by
      refine eventMass_le_of_le_on hα.le hm hcoarse ?_
      filter_upwards [hpos] with ω hω h
      rw [← show y (D ω) = y i from h.2]
      exact hω h.1
    have h₁ := eventMass_mono (P := P) (m := m) hgood hfull
      (fun _ h => ⟨mem_univ _, h.2⟩)
    have h₂ := eventMass_mono (P := P) (m := m) hgood hcoarse
      (fun ω h => ⟨h.1, congrArg y (show D ω = i from h.2)⟩)
    filter_upwards [eventMass_nonneg (P := P) (m := m) (E := E ∩ {ω | D ω = i}),
      h₁, h₂, hbound, eventMass_le_one (P := P) hm hfull] with ω hω h₁ω h₂ω hu hv
    exact ⟨hω, h₁ω, h₂ω.trans hu, hv⟩
  · intro i hi
    have hz : (E ∩ {ω | D ω = i}).indicator (fun _ => (1 : ℝ)) =ᵐ[P] 0 := by
      filter_upwards [hs] with ω hω
      exact indicator_of_notMem (show ω ∉ E ∩ {ω | D ω = i} from
        fun h => hi ((show D ω = i from h.2) ▸ hω h.1)) _
    unfold symbolMass eventMass
    exact (condExp_congr_ae hz).trans (EventuallyEq.of_eq condExp_zero)

end FPP3
