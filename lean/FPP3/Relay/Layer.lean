module

public import FPP3.Relay.Bounds
public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Integrating the levels crossed by one record

For each input the levels are an interval, so Fubini gives the length
of that interval times the weight of the input.
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {L U f : Ω → ℝ} {M : ℝ}

theorem relay_layer (hL : Measurable L) (hU : Measurable U)
    (h : ∀ᵐ ω ∂μ, 0 ≤ L ω ∧ L ω ≤ U ω ∧ U ω ≤ M) (hf : Integrable f μ) :
    IntegrableOn (fun s => ∫ ω in {ω | L ω < s ∧ s ≤ U ω}, f ω ∂μ) (Ioc 0 M) ∧
    (∫ s in Ioc 0 M, ∫ ω in {ω | L ω < s ∧ s ≤ U ω}, f ω ∂μ) =
      ∫ ω, f ω * (U ω - L ω) ∂μ := by
  let S := {p : ℝ × Ω | L p.2 < p.1 ∧ p.1 ≤ U p.2}
  let g := S.indicator (fun p : ℝ × Ω => f p.2)
  have hS : MeasurableSet S :=
    (measurableSet_lt (hL.comp measurable_snd) measurable_fst).inter
      (measurableSet_le measurable_fst (hU.comp measurable_snd))
  have hg : Integrable g ((volume.restrict (Ioc 0 M)).prod μ) :=
    (hf.comp_snd _).indicator hS
  have he (s : ℝ) : (∫ ω in {ω | L ω < s ∧ s ≤ U ω}, f ω ∂μ) = ∫ ω, g (s, ω) ∂μ := by
    have hm : MeasurableSet {ω | L ω < s ∧ s ≤ U ω} :=
      (measurableSet_lt hL measurable_const).inter (measurableSet_le measurable_const hU)
    rw [← integral_indicator hm]
    rfl
  simp_rw [he]
  refine ⟨hg.integral_prod_left, ?_⟩
  rw [← integral_prod _ hg, integral_prod_symm _ hg]
  refine integral_congr_ae ?_
  filter_upwards [h] with ω hω
  change (∫ s in Ioc 0 M, (Ioc (L ω) (U ω)).indicator (fun _ => f ω) s) =
    f ω * (U ω - L ω)
  rw [setIntegral_indicator measurableSet_Ioc,
    inter_eq_right.mpr (Ioc_subset_Ioc hω.1 hω.2.2), setIntegral_const,
    volume_real_Ioc_of_le hω.2.1, smul_eq_mul, mul_comm]

theorem relay_under (hU : RelayBound μ U M) (hf : Integrable f μ) :
    IntegrableOn (fun s => ∫ ω in {ω | s ≤ U ω}, f ω ∂μ) (Ioc 0 M) ∧
    (∫ s in Ioc 0 M, ∫ ω in {ω | s ≤ U ω}, f ω ∂μ) = ∫ ω, f ω * U ω ∂μ := by
  have h := relay_layer (L := fun _ => 0) measurable_const hU.meas
    (hU.bounds.mono fun _ h => ⟨le_rfl, h⟩) hf
  have he : (fun s => ∫ ω in {ω | 0 < s ∧ s ≤ U ω}, f ω ∂μ) =ᵐ[volume.restrict (Ioc 0 M)]
      (fun s => ∫ ω in {ω | s ≤ U ω}, f ω ∂μ) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with s hs
    simp only [hs.1, true_and]
  refine ⟨h.1.congr he, (integral_congr_ae he.symm).trans ?_⟩
  simpa only [sub_zero] using h.2

end FPP3
