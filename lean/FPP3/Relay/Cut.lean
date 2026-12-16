module

public import FPP3.Relay.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Removing a prescribed amount from the upper levels

An atom at the quantile may be split. The retained mass above every level
is at most the positive part of the original tail minus the removed mass.
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem relay_mix_value {x a b : ℝ} (ha : a ≤ x) (hb : x ≤ b) :
    ∃ t, 0 ≤ t ∧ t ≤ 1 ∧ (1 - t) * a + t * b = x := by
  rcases (ha.trans hb).eq_or_lt with he | h
  · exact ⟨0, le_rfl, zero_le_one, by simpa using ha.antisymm (hb.trans_eq he.symm)⟩
  have hp := sub_pos.mpr h
  refine ⟨(x - a) / (b - a), div_nonneg (sub_nonneg.mpr ha) hp.le,
    (div_le_one hp).mpr (sub_le_sub hb le_rfl), ?_⟩
  linarith only [div_mul_cancel₀ (x - a) hp.ne']

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {W G : Ω → ℝ} {M K ξ t : ℝ}

theorem relay_cut_removal (hG : RelayBound μ G K) (hW : RelayBound μ W M)
    (hξ : 0 < ξ) (hu : ξ ≤ ∫ ω, G ω ∂μ) :
    ∃ (x : ℝ) (u : Ω → ℝ), RelayBound μ u 1 ∧ (∫ ω, G ω * u ω ∂μ) = ξ ∧
      (∀ ω, W ω < x → u ω = 0) ∧ (∀ ω, x < W ω → u ω = 1) := by
  obtain ⟨x, hl, hh⟩ := relay_quantile hG hW hξ hu
  obtain ⟨t, h₀, h₁, ht⟩ := relay_mix_value hl hh
  let L := {ω | x < W ω}
  let U := {ω | x ≤ W ω}
  have hL : MeasurableSet L := measurableSet_lt measurable_const hW.meas
  have hU : MeasurableSet U := measurableSet_le measurable_const hW.meas
  let u := fun ω => (1 - t) * L.indicator (fun _ => (1 : ℝ)) ω +
    t * U.indicator (fun _ => (1 : ℝ)) ω
  have hu' : RelayBound μ u 1 := by
    have h := ((RelayBound.const μ (sub_nonneg.mpr h₁)).mul_unit (relayBound_one μ hL)).add
      ((RelayBound.const μ h₀).mul_unit (relayBound_one μ hU))
    rwa [sub_add_cancel] at h
  refine ⟨x, u, hu', ?_, ?_, ?_⟩
  · have he (ω : Ω) : G ω * u ω = (1 - t) * L.indicator G ω + t * U.indicator G ω := by
      by_cases hl' : ω ∈ L <;> by_cases hu'' : ω ∈ U <;> simp [u, hl', hu''] <;> ring
    simp_rw [he]
    rw [integral_add ((hG.indicator hL).integrable.const_mul _)
      ((hG.indicator hU).integrable.const_mul _), integral_const_mul, integral_const_mul,
      integral_indicator hL, integral_indicator hU]
    exact ht
  · intro ω h
    simp [u, L, U, h.not_ge, h.not_gt]
  · intro ω h
    simp [u, L, U, h, h.le]

theorem relay_cut (hG : RelayBound μ G K) (hW : RelayBound μ W M) (hξ : 0 ≤ ξ) :
    ∃ A : Ω → ℝ, RelayBound μ A 1 ∧
      (∫ ω, G ω ∂μ) ≤ ξ + (∫ ω, G ω * A ω ∂μ) ∧
      ∀ s : ℝ, (∫ ω in {ω | s ≤ W ω}, G ω * A ω ∂μ) ≤
        max ((∫ ω in {ω | s ≤ W ω}, G ω ∂μ) - ξ) 0 := by
  rcases hξ.eq_or_lt with he | hp
  · subst ξ
    exact ⟨fun _ => 1, RelayBound.const μ zero_le_one, by simp,
      fun s => by simp⟩
  rcases le_total (∫ ω, G ω ∂μ) ξ with hu | hu
  · refine ⟨fun _ => 0, ⟨measurable_const, Eventually.of_forall fun _ => ⟨le_rfl, zero_le_one⟩⟩,
      by simpa using hu, fun s => ?_⟩
    simp only [mul_zero, integral_zero]
    exact le_max_right _ _
  obtain ⟨x, u, hb, hi, hlo, hhi⟩ := relay_cut_removal hG hW hp hu
  let A := fun ω => 1 - u ω
  have hA : RelayBound μ A 1 := by
    refine ⟨measurable_const.sub hb.meas, ?_⟩
    filter_upwards [hb.bounds] with ω hω
    exact ⟨sub_nonneg.mpr hω.2, sub_le_self _ hω.1⟩
  have he (ω : Ω) : G ω * A ω = G ω - G ω * u ω := by simp [A, mul_sub]
  refine ⟨A, hA, ?_, fun s => ?_⟩
  · simp_rw [he]
    rw [integral_sub hG.integrable (hG.mul hb).integrable, hi, add_sub_cancel]
  have hs : MeasurableSet {ω | s ≤ W ω} := measurableSet_le measurable_const hW.meas
  rcases le_or_gt s x with hx | hx
  · have hset : (∫ ω in {ω | s ≤ W ω}, G ω * u ω ∂μ) = ξ := by
      rw [← hi, ← integral_indicator hs]
      refine integral_congr_ae (Eventually.of_forall fun ω => ?_)
      by_cases h : s ≤ W ω
      · exact indicator_of_mem (show ω ∈ {ω | s ≤ W ω} from h) _
      · simp [h, hlo ω ((lt_of_not_ge h).trans_le hx)]
    simp_rw [he]
    rw [integral_sub hG.integrable.integrableOn (hG.mul hb).integrable.integrableOn, hset]
    exact le_max_left _ _
  have hz : (∫ ω in {ω | s ≤ W ω}, G ω * A ω ∂μ) = 0 := by
    refine (integral_congr_ae (g := fun _ => (0 : ℝ)) ?_).trans (integral_zero _ _)
    filter_upwards [ae_restrict_mem hs] with ω hω
    simp [A, hhi ω (hx.trans_le hω)]
  rw [hz]
  exact le_max_right _ _

end FPP3
