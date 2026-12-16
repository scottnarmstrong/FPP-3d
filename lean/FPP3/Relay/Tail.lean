module

public import FPP3.Relay.Bounds
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Quantiles of a weighted level

Left limits include the mass at the specified level and right limits
exclude it. The quantile statement keeps both bounds for splitting an atom.
-/

public section

open MeasureTheory Set Real Filter Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {W G : Ω → ℝ} {M K ξ : ℝ} {S : Set Ω} {l : Filter ℝ}

theorem relay_tail_limit [l.IsCountablyGenerated] (hG : RelayBound μ G K)
    (hW : Measurable W) (hS : MeasurableSet S)
    (h : ∀ ω, ∀ᶠ s in l, s ≤ W ω ↔ ω ∈ S) :
    Tendsto (fun s => ∫ ω in {ω | s ≤ W ω}, G ω ∂μ) l (𝓝 (∫ ω in S, G ω ∂μ)) := by
  let f := fun s : ℝ => {ω | s ≤ W ω}.indicator G
  have hf (s : ℝ) : RelayBound μ (f s) K :=
    hG.indicator (measurableSet_le measurable_const hW)
  have he (s : ℝ) : (∫ ω in {ω | s ≤ W ω}, G ω ∂μ) = ∫ ω, f s ω ∂μ :=
    (integral_indicator (measurableSet_le measurable_const hW)).symm
  simp_rw [he, ← integral_indicator hS]
  refine tendsto_integral_filter_of_dominated_convergence (fun _ => K)
    (Eventually.of_forall fun s => (hf s).meas.aestronglyMeasurable)
    (Eventually.of_forall fun s => ?_) (integrable_const _) (Eventually.of_forall fun ω => ?_)
  · filter_upwards [(hf s).bounds] with ω hω
    simpa only [Real.norm_eq_abs, abs_of_nonneg hω.1] using hω.2
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [h ω] with s hs
    by_cases hw : ω ∈ S <;> simp [f, hs, hw]

theorem relay_tail_left (hG : RelayBound μ G K) (hW : Measurable W) (x : ℝ) :
    Tendsto (fun s => ∫ ω in {ω | s ≤ W ω}, G ω ∂μ) (𝓝[<] x)
      (𝓝 (∫ ω in {ω | x ≤ W ω}, G ω ∂μ)) := by
  refine relay_tail_limit hG hW (measurableSet_le measurable_const hW) fun ω => ?_
  rcases le_or_gt x (W ω) with h | h
  · filter_upwards [self_mem_nhdsWithin] with s hs
    exact iff_of_true ((mem_Iio.mp hs).le.trans h) h
  · filter_upwards [mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds h)] with s hs
    exact iff_of_false (mem_Ioi.mp hs).not_ge h.not_ge

theorem relay_tail_right (hG : RelayBound μ G K) (hW : Measurable W) (x : ℝ) :
    Tendsto (fun s => ∫ ω in {ω | s ≤ W ω}, G ω ∂μ) (𝓝[>] x)
      (𝓝 (∫ ω in {ω | x < W ω}, G ω ∂μ)) := by
  refine relay_tail_limit hG hW (measurableSet_lt measurable_const hW) fun ω => ?_
  rcases lt_or_ge x (W ω) with h | h
  · filter_upwards [mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds h)] with s hs
    exact iff_of_true (mem_Iio.mp hs).le h
  · filter_upwards [self_mem_nhdsWithin] with s hs
    exact iff_of_false (h.trans_lt (mem_Ioi.mp hs)).not_ge h.not_gt

theorem relay_quantile (hG : RelayBound μ G K) (hW : RelayBound μ W M)
    (hξ : 0 < ξ) (hu : ξ ≤ ∫ ω, G ω ∂μ) :
    ∃ x, (∫ ω in {ω | x < W ω}, G ω ∂μ) ≤ ξ ∧
      ξ ≤ (∫ ω in {ω | x ≤ W ω}, G ω ∂μ) := by
  let U := {s : ℝ | ξ ≤ ∫ ω in {ω | s ≤ W ω}, G ω ∂μ}
  have h₀ : U.Nonempty := by
    refine ⟨0, ?_⟩
    change ξ ≤ ∫ ω in {ω | 0 ≤ W ω}, G ω ∂μ
    rw [← integral_indicator (measurableSet_le measurable_const hW.meas)]
    exact hu.trans_eq (integral_congr_ae (hW.nonneg.mono fun ω hω =>
      (indicator_of_mem (show ω ∈ {ω | 0 ≤ W ω} from hω) G).symm))
  have hb : BddAbove U := by
    refine ⟨M, ?_⟩
    intro s hs
    change ξ ≤ ∫ ω in {ω | s ≤ W ω}, G ω ∂μ at hs
    by_contra! h
    have hz : {ω | s ≤ W ω}.indicator G =ᵐ[μ] 0 := by
      filter_upwards [hW.upper] with ω hω
      exact indicator_of_notMem (show ω ∉ {ω | s ≤ W ω} from (hω.trans_lt h).not_ge) G
    rw [← integral_indicator (measurableSet_le measurable_const hW.meas),
      integral_congr_ae hz] at hs
    simp only [Pi.zero_apply, integral_zero] at hs
    exact hξ.not_ge hs
  refine ⟨sSup U, le_of_tendsto (relay_tail_right hG hW.meas _) ?_,
    ge_of_tendsto (relay_tail_left hG hW.meas _) ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with s hs
    exact le_of_not_gt fun h => (mem_Ioi.mp hs).not_ge (le_csSup hb (show s ∈ U from h.le))
  · filter_upwards [self_mem_nhdsWithin] with s hs
    obtain ⟨t, ht, hst⟩ := exists_lt_of_lt_csSup h₀ (mem_Iio.mp hs)
    exact le_trans ht (setIntegral_mono_set hG.integrable.integrableOn
      (ae_restrict_of_ae hG.nonneg) (Eventually.of_forall fun _ h => hst.le.trans h))

end FPP3
