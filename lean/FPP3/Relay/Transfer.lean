module

public import FPP3.Relay.Restricted
import Mathlib.Tactic.Linarith

/-!
# Transfer an input from the right interval to its left neighbor

A single conditional expectation determines the fraction of the
intermediate output set that can be used as the new input.
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem relay_fraction_le {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ (if y < x then 1 else x / y) ∧ (if y < x then 1 else x / y) ≤ 1 := by
  rcases lt_or_ge y x with h | h
  · simp [h]
  rw [ite_eq_right h.not_gt]
  refine ⟨div_nonneg hx hy, ?_⟩
  rcases hy.eq_or_lt with he | hp
  · simp [← he]
  exact (div_le_one hp).mpr h

theorem relay_fraction_mul {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (if y < x then 1 else x / y) * y = if y < x then y else x := by
  split
  · exact one_mul _
  next h =>
    rcases hy.eq_or_lt with he | hp
    · have h' := (le_of_not_gt h).trans_eq he.symm
      simp [← h'.antisymm hx, ← he]
    exact div_mul_cancel₀ _ hp.ne'

variable {Ω : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {μ : Measure Ω} [IsFiniteMeasure μ] {θ : ℝ} {f F g : Ω → ℝ} {O S : Set Ω}

theorem relay_transfer_balance (hm : m ≤ mΩ)
    (hf : RelayBound μ f 1) (hg : RelayBound μ g 1) (hS : MeasurableSet[m] S)
    (he : ∀ᵐ ω ∂μ, μ[f | m] ω - θ * μ[F | m] ω =
      S.indicator (μ[f | m]) ω - θ * S.indicator (μ[g | m]) ω) :
    (∫ ω, f ω ∂μ) - θ * (∫ ω, F ω ∂μ) = (∫ ω in S, f ω ∂μ) - θ * (∫ ω in S, g ω ∂μ) := by
  have hs := hm S hS
  have h := integral_congr_ae he
  rw [integral_sub integrable_condExp (integrable_condExp.const_mul _), integral_const_mul,
    integral_sub (integrable_condExp.indicator hs) ((integrable_condExp.indicator hs).const_mul _),
    integral_const_mul, integral_condExp hm, integral_condExp hm,
    integral_indicator hs, integral_indicator hs, setIntegral_condExp hm hf.integrable hS,
    setIntegral_condExp hm hg.integrable hS] at h
  exact h

theorem relay_transfer (hm : m ≤ mΩ) (hθ : 0 < θ) (hf : RelayBound μ f 1)
    (hO : MeasurableSet O) :
    ∃ (F : Ω → ℝ) (S : Set Ω), RelayBound μ F 1 ∧ {ω | 0 < F ω} ⊆ O ∧
      MeasurableSet[m] S ∧ (∀ᵐ ω ∂μ, θ * μ[F | m] ω ≤ μ[f | m] ω) ∧
      (∫ ω, f ω ∂μ) - θ * (∫ ω, F ω ∂μ) = (∫ ω in S, f ω ∂μ) - θ * μ.real (O ∩ S) := by
  let g := O.indicator (fun _ => (1 : ℝ))
  have hg : RelayBound μ g 1 := relayBound_one μ hO
  let w := μ[f | m]
  let z := μ[g | m]
  have hw : Measurable[m] w := stronglyMeasurable_condExp.measurable
  have hz : Measurable[m] z := stronglyMeasurable_condExp.measurable
  let S := {ω | θ * z ω < w ω}
  have hS : MeasurableSet[m] S := measurableSet_lt (measurable_const.mul hz) hw
  let u := fun ω => if θ * z ω < w ω then 1 else w ω / (θ * z ω)
  have hu : Measurable[m] u :=
    Measurable.ite hS measurable_const (hw.div (measurable_const.mul hz))
  have hb : ∀ᵐ ω ∂μ, 0 ≤ w ω ∧ 0 ≤ θ * z ω := by
    filter_upwards [(hf.cond hm).nonneg, (hg.cond hm).nonneg] with ω hw' hz'
    exact ⟨hw', mul_nonneg hθ.le hz'⟩
  have hu' : RelayBound μ u 1 :=
    ⟨hu.mono hm le_rfl, hb.mono fun _ h => relay_fraction_le h.1 h.2⟩
  let F := u * g
  have hF : RelayBound μ F 1 := hu'.mul_unit hg
  have he : ∀ᵐ ω ∂μ, θ * μ[F | m] ω = if θ * z ω < w ω then θ * z ω else w ω := by
    have hc : μ[F | m] =ᵐ[μ] u * z :=
      condExp_mul_of_stronglyMeasurable_left hu.stronglyMeasurable hF.integrable hg.integrable
    filter_upwards [hc, hb] with ω hω h
    rw [hω, Pi.mul_apply, mul_left_comm]
    exact relay_fraction_mul h.1 h.2
  refine ⟨F, S, hF, ?_, hS, ?_, ?_⟩
  · intro ω h
    by_contra hn
    simp [F, g, hn] at h
  · filter_upwards [he] with ω hω
    rw [hω]
    split
    · exact le_of_lt ‹_›
    · exact le_rfl
  · have hs : (∫ ω in S, g ω ∂μ) = μ.real (O ∩ S) := by
      unfold g
      rw [setIntegral_indicator hO, setIntegral_const,
        smul_eq_mul, mul_one, inter_comm]
    rw [← hs]
    refine relay_transfer_balance hm hf hg hS ?_
    filter_upwards [he] with ω hω
    rw [hω]
    change w ω - _ = S.indicator w ω - θ * S.indicator z ω
    by_cases h : θ * z ω < w ω
    · rw [ite_eq_left h, indicator_of_mem (show ω ∈ S from h), indicator_of_mem (show ω ∈ S from h)]
    · rw [ite_eq_right h, indicator_of_notMem (show ω ∉ S from h),
        indicator_of_notMem (show ω ∉ S from h), mul_zero, sub_self, sub_self]

end FPP3
