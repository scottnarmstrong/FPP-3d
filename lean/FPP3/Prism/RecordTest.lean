module

public import FPP3.Prism.ConditionalRecord
public import FPP3.Prism.Exposure
import IsotropicVariance.Infra.Entropy.Basic
import Mathlib.Tactic.Linarith

/-!
# Exponential tests chosen by the record

Prove an entropy bound under the actual law by establishing exponential
moments with each possible record held fixed. This form works directly
with conditional probabilities and includes records of probability zero.
-/

public section

open MeasureTheory Filter Set Real

namespace FPP3

variable {Ω ι : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem atom_exponential_test {p F : Ω → ℝ} (hp : Integrable p P)
    (hb : ∀ᵐ ω ∂P, 0 ≤ p ω ∧ p ω ≤ 1) (hf : Integrable F P)
    (he : Integrable (fun ω => exp (F ω)) P) (hu : (∫ ω, exp (F ω) ∂P) ≤ 1) :
    (∫ ω, p ω * F ω ∂P) ≤
      (∫ ω, p ω * log (p ω) ∂P) - (∫ ω, p ω ∂P) * log (∫ ω, p ω ∂P) := by
  let a := ∫ ω, p ω ∂P
  have h₀ : 0 ≤ᵐ[P] p := hb.mono fun _ h => h.1
  have hl := integrable_unit_mul_log hp.aemeasurable hb
  rcases (integral_nonneg_of_ae h₀).eq_or_lt with hz | ha
  · have hzero := (integral_eq_zero_iff_of_nonneg_ae h₀ hp).mp hz.symm
    have hfzero : (fun ω => p ω * F ω) =ᵐ[P] 0 := by
      filter_upwards [hzero] with ω hω
      simp [hω]
    have hlzero : (fun ω => p ω * log (p ω)) =ᵐ[P] 0 := by
      filter_upwards [hzero] with ω hω
      simp [hω]
    rw [integral_congr_ae hfzero, integral_congr_ae hlzero, ← hz]
    simp
  · have hi : Integrable (fun ω => p ω * F ω) P :=
      hf.bdd_mul hp.aestronglyMeasurable (c := 1) (hb.mono fun ω h => by
        rw [Real.norm_eq_abs, abs_of_nonneg h.1]
        exact h.2)
    have hj : Integrable (fun ω => p ω * F ω + p ω * log a) P := hi.add (hp.mul_const _)
    have hk : Integrable (fun ω => p ω * F ω + p ω * log a + p ω) P := hj.add hp
    have h : (∫ ω, p ω * F ω + p ω * log a + p ω - a * exp (F ω) ∂P) ≤
        ∫ ω, p ω * log (p ω) ∂P := by
      refine integral_mono_ae (hk.sub (he.const_mul a)) hl ?_
      filter_upwards [hb] with ω hω
      have hw := IsotropicVariance.Infra.Entropy.mul_log_ge (p ω) hω.1
        (mul_pos (show 0 < a from ha) (exp_pos (F ω)))
      rw [log_mul ha.ne' (exp_pos _).ne', log_exp] at hw
      linarith
    rw [integral_sub hk (he.const_mul _), integral_add hj hp, integral_add hi (hp.mul_const _),
      integral_mul_const, integral_const_mul] at h
    unfold a at h
    linarith [mul_le_of_le_one_right ha.le hu]

theorem eventMass_pairing {E : Set Ω} {F : Ω → ℝ}
    (hm : m ≤ mΩ) (hE : MeasurableSet E)
    (hf : Integrable F P) (ha : AEStronglyMeasurable[m] F P) :
    (∫ ω, eventMass P m E ω * F ω ∂P) = ∫ ω, E.indicator F ω ∂P := by
  let f := E.indicator (fun _ => (1 : ℝ))
  have hi : Integrable f P := (integrable_const _).indicator hE
  have he : f * F = E.indicator F := by
    funext ω
    by_cases h : ω ∈ E <;> simp [f, h]
  have hprod : Integrable (f * F) P := he.symm ▸ hf.indicator hE
  have h := condExp_mul_of_aestronglyMeasurable_right ha hprod hi
  rw [← he, ← integral_condExp (f := f * F) hm, integral_congr_ae h]
  rfl

variable [Fintype ι] {D : Ω → ι}

omit [IsProbabilityMeasure P] in
theorem integrable_selected {F : ι → Ω → ℝ} (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hf : ∀ i, Integrable (F i) P) : Integrable (fun ω => F (D ω) ω) P := by
  classical
  have h : (fun ω => F (D ω) ω) = fun ω => ∑ i, {x | D x = i}.indicator (F i) ω := by
    ext ω
    simp [indicator]
  rw [h]
  exact integrable_finsetSum _ fun i _ => (hf i).indicator (hd i)

theorem record_exponential_test {F : ι → Ω → ℝ}
    (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hf : ∀ i, Integrable (F i) P) (ha : ∀ i, AEStronglyMeasurable[m] (F i) P)
    (he : ∀ i, Integrable (fun ω => exp (F i ω)) P)
    (hu : ∀ i, (∫ ω, exp (F i ω) ∂P) ≤ 1) :
    (∫ ω, F (D ω) ω ∂P) ≤ recordInformation P (symbolMass P m D univ) := by
  classical
  have h : (fun ω => F (D ω) ω) = fun ω => ∑ i, {x | D x = i}.indicator (F i) ω := by
    ext ω
    simp [indicator]
  rw [h, integral_finsetSum _ (fun i _ => (hf i).indicator (hd i))]
  unfold recordInformation symbolMass
  simp only [univ_inter]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [← eventMass_pairing hm (hd i) (hf i) (ha i)]
  exact atom_exponential_test integrable_condExp
    (eventMass_nonneg.and (eventMass_le_one hm (hd i))) (hf i) (he i) (hu i)

theorem recordInformation_nonneg (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i}) :
    0 ≤ recordInformation P (symbolMass P m D univ) := by
  simpa using record_exponential_test (P := P) (F := fun _ _ => 0) hm hd
    (fun _ => integrable_const _) (fun _ => aestronglyMeasurable_const)
    (fun _ => integrable_const _) (fun _ => by simp)

end FPP3
