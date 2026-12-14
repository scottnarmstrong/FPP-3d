module

public import FPP3.Prism.RawMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One version of all regional marks preserving every block bound
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter

namespace FPP3

variable {Ω ι β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {D : Ω → β} {d : β} {E : Set Ω}
  {F : Ω → ι → ℝ} {M R : ℝ} {J : Finset ι}

noncomputable def markCap (F : Ω → ι → ℝ) (J : Finset ι) : ℝ :=
  ⨆ x, (∑ i ∈ J, F x i^2)

def markSet (F G : Ω → ι → ℝ) : Set Ω :=
  ⋂ J : Finset ι, {x | (∑ i ∈ J, G x i^2) ≤ markCap F J}

noncomputable def recordMark (P : Measure Ω) (m : MeasurableSpace Ω) (D : Ω → β) (d : β)
    (F : Ω → ι → ℝ) : Ω → ι → ℝ :=
  let G := @rawRecordMark Ω ι β mΩ P m D d F
  (markSet F G).indicator G

omit mΩ in
theorem markCap_nonneg (F : Ω → ι → ℝ) (J : Finset ι) :
    0 ≤ markCap F J :=
  Real.iSup_nonneg fun _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

omit mΩ in
theorem markCap_le (hR : 0 ≤ R) (hb : ∀ x, (∑ i ∈ J, F x i^2) ≤ R) :
    markCap F J ≤ R := Real.iSup_le hb hR

omit mΩ in
theorem le_markCap (hb : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (x : Ω) (J : Finset ι) :
    (∑ i ∈ J, F x i^2) ≤ markCap F J := by
  choose L hL using hb
  refine le_ciSup (f := fun x => (∑ i ∈ J, F x i^2)) ⟨∑ i ∈ J, (L i)^2, ?_⟩ x
  rintro _ ⟨y,rfl⟩
  exact Finset.sum_le_sum fun i _ =>
    (sq_abs _).symm.le.trans (pow_le_pow_left₀ (abs_nonneg _) (hL i y) 2)

omit [IsProbabilityMeasure P] in
theorem regional_recordMark [Fintype ι] :
    Measurable[m] (recordMark P m D d F) := by
  have hh : Measurable[m] (rawRecordMark P m D d F) := regional_rawRecordMark
  refine hh.indicator (MeasurableSet.iInter fun J => ?_)
  exact measurableSet_le
    (Finset.measurable_sum J fun i _ => ((measurable_pi_apply i).comp hh).pow_const _) measurable_const

omit [IsProbabilityMeasure P] in
theorem recordMark_sq (hR : 0 ≤ R) (hb : ∀ x, (∑ i ∈ J, F x i^2) ≤ R) (x : Ω) :
    (∑ i ∈ J, recordMark P m D d F x i^2) ≤ R := by
  classical
  by_cases hx : x ∈ markSet F (rawRecordMark P m D d F)
  · simp only [recordMark,indicator_of_mem hx]
    exact (show (∑ i ∈ J, rawRecordMark P m D d F x i^2) ≤ markCap F J from
      mem_iInter.mp hx J).trans (markCap_le hR hb)
  simpa only [recordMark,indicator_of_notMem hx,Pi.zero_apply,
    zero_pow (show 2 ≠ 0 by decide),Finset.sum_const_zero] using hR

omit [IsProbabilityMeasure P] in
theorem recordMark_bound (i : ι) (hM : 0 ≤ M) (hb : ∀ x, |F x i| ≤ M) (x : Ω) :
    |recordMark P m D d F x i| ≤ M := by
  have hh := recordMark_sq (P := P) (m := m) (D := D) (d := d) (F := F)
    (J := {i}) (sq_nonneg M) (fun y => by
      rw [Finset.sum_singleton,← sq_abs]
      exact pow_le_pow_left₀ (abs_nonneg _) (hb y) 2) x
  rw [Finset.sum_singleton,← sq_abs] at hh
  exact (sq_le_sq₀ (abs_nonneg _) hM).mp hh

end FPP3
