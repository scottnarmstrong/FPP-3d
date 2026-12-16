module

public import FPP3.Relay.Data
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.PullOut

/-!
# Bounded inputs and record tests
-/

public section

open MeasureTheory Set Filter

namespace FPP3

variable {Ω ι : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N : ℕ} {H K L : ℝ} {S : Set Ω} {f g : Ω → ℝ}

theorem RelayBound.nonneg (hf : RelayBound μ f K) : ∀ᵐ ω ∂μ, 0 ≤ f ω :=
  hf.bounds.mono fun _ h => h.1

theorem RelayBound.upper (hf : RelayBound μ f K) : ∀ᵐ ω ∂μ, f ω ≤ K :=
  hf.bounds.mono fun _ h => h.2

theorem RelayBound.positiveSet (hf : RelayBound μ f K) : MeasurableSet {ω | 0 < f ω} :=
  measurableSet_lt measurable_const hf.meas

theorem RelayBound.integral_nonneg (hf : RelayBound μ f K) : 0 ≤ ∫ ω, f ω ∂μ :=
  integral_nonneg_of_ae hf.nonneg

theorem RelayBound.const (μ : Measure Ω) (hK : 0 ≤ K) :
    RelayBound μ (fun _ => K) K :=
  ⟨measurable_const, Eventually.of_forall fun _ => ⟨hK, le_rfl⟩⟩

theorem RelayBound.indicator (hf : RelayBound μ f K) (hS : MeasurableSet S) :
    RelayBound μ (S.indicator f) K := by
  refine ⟨hf.meas.indicator hS, ?_⟩
  filter_upwards [hf.bounds] with ω hω
  by_cases h : ω ∈ S
  · rw [indicator_of_mem h]; exact hω
  · rw [indicator_of_notMem h]; exact ⟨le_rfl, hω.1.trans hω.2⟩

theorem relayBound_one (μ : Measure Ω) (hS : MeasurableSet S) :
    RelayBound μ (S.indicator fun _ => 1) 1 :=
  (RelayBound.const μ zero_le_one).indicator hS

theorem RelayBound.add (hf : RelayBound μ f K) (hg : RelayBound μ g L) :
    RelayBound μ (fun ω => f ω + g ω) (K + L) := by
  refine ⟨hf.meas.add hg.meas, ?_⟩
  filter_upwards [hf.bounds, hg.bounds] with ω h k
  exact ⟨add_nonneg h.1 k.1, add_le_add h.2 k.2⟩

theorem RelayBound.mul (hf : RelayBound μ f K) (hg : RelayBound μ g L) :
    RelayBound μ (fun ω => f ω * g ω) (K * L) := by
  refine ⟨hf.meas.mul hg.meas, ?_⟩
  filter_upwards [hf.bounds, hg.bounds] with ω h k
  exact ⟨mul_nonneg h.1 k.1, mul_le_mul h.2 k.2 k.1 (h.1.trans h.2)⟩

theorem RelayBound.mul_unit (hf : RelayBound μ f K) (hg : RelayBound μ g 1) :
    RelayBound μ (fun ω => f ω * g ω) K := by
  simpa only [mul_one] using hf.mul hg

theorem RelayBound.sq (hf : RelayBound μ f K) :
    RelayBound μ (fun ω => f ω ^ 2) (K ^ 2) := by
  simpa only [pow_two] using hf.mul hf

theorem relayBound_sum [Countable ι] {u : ι → Ω → ℝ} {M : ι → ℝ}
    (T : Finset ι) (hu : ∀ i, RelayBound μ (u i) (M i)) :
    RelayBound μ (fun ω => ∑ i ∈ T, u i ω) (∑ i ∈ T, M i) := by
  refine ⟨Finset.measurable_fun_sum _ (fun i _ => (hu i).meas), ?_⟩
  filter_upwards [ae_all_iff.mpr (fun i => (hu i).bounds)] with ω hω
  exact ⟨Finset.sum_nonneg fun i _ => (hω i).1, Finset.sum_le_sum fun i _ => (hω i).2⟩

variable [IsFiniteMeasure μ]

theorem RelayBound.integrable (hf : RelayBound μ f K) : Integrable f μ := by
  refine Integrable.of_bound hf.meas.aestronglyMeasurable K ?_
  filter_upwards [hf.bounds] with ω hω
  simpa only [Real.norm_eq_abs, abs_of_nonneg hω.1] using hω.2

theorem RelayBound.cond (hf : RelayBound μ f K) (hm : m ≤ mΩ) :
    RelayBound μ (μ[f | m]) K := by
  have hc : μ[f | m] ≤ᵐ[μ] μ[fun _ => K | m] :=
    condExp_mono hf.integrable (integrable_const _) hf.upper
  rw [condExp_const hm] at hc
  exact ⟨stronglyMeasurable_condExp.measurable.mono hm le_rfl,
    (condExp_nonneg (m := m) hf.nonneg).and hc⟩

theorem RelayBound.integral_le_support (hf : RelayBound μ f 1) :
    (∫ ω, f ω ∂μ) ≤ μ.real {ω | 0 < f ω} := by
  rw [← integral_indicator_one hf.positiveSet]
  refine integral_mono_ae hf.integrable (relayBound_one μ hf.positiveSet).integrable ?_
  filter_upwards [hf.upper] with ω hω
  by_cases h : 0 < f ω
  · rw [indicator_of_mem (show ω ∈ {ω | 0 < f ω} from h)]
    exact hω
  · rw [indicator_of_notMem (show ω ∉ {ω | 0 < f ω} from h)]
    exact le_of_not_gt h

theorem RelayBound.integral_cond_mul
    (hf : RelayBound μ f K) (hg : RelayBound μ g L) (hm : m ≤ mΩ) (hgm : Measurable[m] g) :
    (∫ ω, μ[f | m] ω * g ω ∂μ) = ∫ ω, f ω * g ω ∂μ := by
  have h : μ[f * g | m] =ᵐ[μ] μ[f | m] * g :=
    condExp_mul_of_stronglyMeasurable_right hgm.stronglyMeasurable
      (hf.mul hg).integrable hf.integrable
  exact (integral_congr_ae h.symm).trans (integral_condExp hm)

end FPP3
