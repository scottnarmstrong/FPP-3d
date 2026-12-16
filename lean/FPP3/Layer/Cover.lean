module

public import FPP3.Layer.Data
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Tactic.Linarith

/-!
# Measurable covers using only the observed field

For a continuous observation of the field, pull back a measurable hull
under the observed law. Compact sets in the complement of an ordinary
hull have compact images avoiding the observed event. Inner regularity
then shows that the pullback loses no probability.
-/

public section

open MeasureTheory Set

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem layer_observation_cover (μ : Measure RationalField) [IsProbabilityMeasure μ]
    {f : RationalField → RationalField} (hf : Continuous f) (A : Set RationalField) :
    ∃ B, MeasurableSet B ∧ A ⊆ B ∧ μ.real (f ⁻¹' B) ≤ μ.real (f ⁻¹' A) := by
  let B := toMeasurable (μ.map f) A
  let H := toMeasurable μ (f ⁻¹' A)
  have hb : MeasurableSet B := measurableSet_toMeasurable _ _
  have hh : MeasurableSet H := measurableSet_toMeasurable _ _
  have he : μ.real H = μ.real (f ⁻¹' A) := by
    rw [Measure.real, Measure.real, show μ H = μ (f ⁻¹' A) from measure_toMeasurable _]
  refine ⟨B, hb, subset_toMeasurable _ _, ?_⟩
  have hm := hb.preimage hf.measurable
  have ht : μ Hᶜ ≤ μ (f ⁻¹' B)ᶜ := by
    rw [hh.compl.measure_eq_iSup_isCompact_of_ne_top (measure_ne_top μ _)]
    refine iSup_le fun K => iSup_le fun hK => iSup_le fun hc => ?_
    have hk : A ⊆ (f '' K)ᶜ := by
      rintro _ hA ⟨x, hx, rfl⟩
      exact hK hx (subset_toMeasurable μ (f ⁻¹' A) (show x ∈ f ⁻¹' A from hA))
    have hu : μ (f ⁻¹' B) ≤ μ Kᶜ := by
      rw [← Measure.map_apply hf.measurable hb,
        show μ.map f B = μ.map f A from measure_toMeasurable _]
      refine (measure_mono hk).trans ?_
      rw [Measure.map_apply hf.measurable (hc.image hf).measurableSet.compl]
      exact measure_mono (fun x hx hy => hx (mem_image_of_mem f hy))
    have hv : μ.real (f ⁻¹' B) ≤ μ.real Kᶜ :=
      ENNReal.toReal_mono (measure_ne_top μ _) hu
    rw [measureReal_compl hc.measurableSet] at hv
    apply (ENNReal.toReal_le_toReal (measure_ne_top μ _) (measure_ne_top μ _)).mp
    change μ.real K ≤ μ.real (f ⁻¹' B)ᶜ
    rw [measureReal_compl hm]
    linarith only [hv]
  have hv : μ.real Hᶜ ≤ μ.real (f ⁻¹' B)ᶜ :=
    ENNReal.toReal_mono (measure_ne_top μ _) ht
  rw [measureReal_compl hh, measureReal_compl hm, he] at hv
  linarith only [hv]

end FPP3
