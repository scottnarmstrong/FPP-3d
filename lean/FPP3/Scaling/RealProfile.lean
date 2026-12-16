module

public import FPP3.Scaling.WeakMoments
public import FPP3.Scaling.FixedTime
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The axial scaling profile along every convergent subsequence
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- The profile is indexed by arbitrary positive real times.
The normalization uses the same reference scale for every time. -/
theorem real_axis_profile (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop)
    (hν : Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L j)) atTop (𝓝 ν)) (ht : 0 < t) :
    let A := axisFluctuation μ id f σ
    Tendsto (fun j => A (t*L j) / A (L j)) atTop (𝓝 (fieldFluctuation ν ht)) ∧
    Tendsto (fun j => axisBias μ f σ (t*L j) / A (L j)) atTop (𝓝 (fieldBias ν ht)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  intro A
  obtain ⟨r,hr,he⟩ := bounded_time_exp hμ hf hσ ha hb hT hc hc₀ h hQ hL ht
  have hm (j) := realFluctuationField_measurable (μ := μ) hf hσ ha hb (L j)
  obtain ⟨hmean,hvar⟩ := weak_two_moments hm hν (realOrigin_continuous ht) hr he
  exact ⟨hvar.sqrt.congr fun j => (realOrigin_statistics (μ := μ) hf hσ ha hb _ ht).1,
    hmean.congr fun j => (realOrigin_statistics (μ := μ) hf hσ ha hb _ ht).2⟩

theorem real_unit_variance (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop)
    (hν : Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L j)) atTop (𝓝 ν)) :
    variance (realOrigin zero_lt_one) (ν : Measure RealField) = 1 := by
  have hunit := (real_axis_profile hμ hf hσ ha hb hT hc hc₀ h hQ hL hν zero_lt_one).1
  have he : fieldFluctuation ν zero_lt_one = 1 := by
    refine tendsto_nhds_unique hunit (tendsto_const_nhds.congr' ?_)
    filter_upwards [hL.eventually (eventually_ge_atTop T)] with j hj
    rw [one_mul,div_self (h.positive hj).ne']
  have hs := Real.sq_sqrt (variance_nonneg (realOrigin zero_lt_one) (ν : Measure RealField))
  change (fieldFluctuation ν zero_lt_one)^2 = _ at hs
  rwa [he,one_pow,eq_comm] at hs

theorem real_axis_products (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop)
    (hν : Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L j)) atTop (𝓝 ν))
    (hs : 0 < s) (ht : 0 < t) (hst : s ≤ t) :
    c * (t/s)^α * fieldFluctuation ν hs ≤ fieldFluctuation ν ht ∧
    fieldFluctuation ν ht ≤ c⁻¹ * (t/s)^β * fieldFluctuation ν hs := by
  let A := axisFluctuation μ id f σ
  have he : ∀ᶠ j in atTop,
      c * (t/s)^α * (A (s*L j) / A (L j)) ≤ A (t*L j) / A (L j) ∧
      A (t*L j) / A (L j) ≤ c⁻¹ * (t/s)^β * (A (s*L j) / A (L j)) := by
    filter_upwards [hL.eventually (eventually_ge_atTop T),
      (hL.const_mul_atTop hs).eventually (eventually_ge_atTop T)] with j hj hm
    have hl := zero_lt_one.trans_le (hT.trans hj)
    obtain ⟨hp,hlo,hup⟩ := h _ hm _ (mul_le_mul_of_nonneg_right hst hl.le)
    rw [mul_div_mul_right _ _ hl.ne'] at hlo hup
    have hp' := h.positive hj
    rw [← mul_div_assoc,← mul_div_assoc]
    exact ⟨div_le_div_of_nonneg_right ((le_div_iff₀ hp).mp hlo) hp'.le,
      div_le_div_of_nonneg_right ((div_le_iff₀ hp).mp hup) hp'.le⟩
  have hs' := (real_axis_profile hμ hf hσ ha hb hT hc hc₀ h hQ hL hν hs).1
  have ht' := (real_axis_profile hμ hf hσ ha hb hT hc hc₀ h hQ hL hν ht).1
  exact ⟨le_of_tendsto_of_tendsto (hs'.const_mul _) ht' (he.mono fun _ h => h.1),
    le_of_tendsto_of_tendsto ht' (hs'.const_mul _) (he.mono fun _ h => h.2)⟩

end FPP3
