module

public import FPP3.Orbit.SavingScale
public import FPP3.Orbit.UniquePower
public import FPP3.Indices.DyadicBias
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Testing the exponents with ratios of midpoint savings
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

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

theorem SpaceTimeLimits.saving_sharp (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) :
    SharpSlope (fun x => -logProfile (midpointSaving m) x) (-lowerIndex A) ∧
    SharpSlope (logProfile (midpointSaving m)) (upperIndex A) := by
  obtain ⟨_,hl,hu⟩ := hp.sharp hT hc
  obtain ⟨r,hr,hw⟩ := h.saving_window hK hc₀ hc₁ hβ
  obtain ⟨D,hD,he⟩ := log_profile_difference (h.ratios hp).1 hr hw
  refine ⟨hl.transfer hD ?_,hu.transfer hD he⟩
  filter_upwards [he] with x hx
  rwa [neg_sub_neg,abs_sub_comm]

theorem SpaceTimeLimits.saving_tests (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) :
    PowerTests V savingRatio (lowerIndex A) (upperIndex A) ∧
    DyadicTests V (dyadicSlope savingRatio) (lowerIndex A) (upperIndex A) := by
  obtain ⟨hl,hu⟩ := h.saving_sharp hp hT hc hK hc₀ hc₁ hβ
  have hr := h.saving_ratios hp hK hc₀ hc₁ hβ
  exact ⟨hr.tests h _ _ hl hu,hr.dyadic_tests h _ _ hl hu⟩

theorem LimitRatios.common_value (hr : LimitRatios V F B) (hν : IsScalingLimit V ν)
    (ht : 0 < t) (hR : Tendsto (fun n => F (t*n) / F n) atTop (𝓝 R)) :
    B ν t = R := by
  obtain ⟨L,hL,hν⟩ := hν
  exact tendsto_nhds_unique (hr.2 L _ hL hν t ht).2 (hR.comp hL)

/-- A single dilation suffices. The common value need not be known in advance. -/
theorem SpaceTimeLimits.saving_exponent (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (ht : 1 < t) (hR : Tendsto (fun n => midpointSaving m (t*n) / midpointSaving m n)
      atTop (𝓝 R)) :
    0 < R ∧ (lowerIndex A = log R / log t ∧ upperIndex A = log R / log t) ∧
    Tendsto (fun n => log (A n) / log n) atTop (𝓝 (log R / log t)) ∧
    ∀ Q, IsScalingLimit V Q → FieldExponent Q (log R / log t) := by
  have hr := h.saving_ratios hp hK hc₀ hc₁ hβ
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 (fun j => (j:ℝ)) tendsto_natCast_atTop_atTop
  have hq : IsScalingLimit V Q :=
    ⟨fun j => (τ j:ℝ),tendsto_natCast_atTop_atTop.comp hτ.tendsto_atTop,hQ⟩
  have ht' := zero_lt_one.trans ht
  have hpos : 0 < R := hr.common_value hq ht' hR ▸ hr.positive hq ht'
  refine ⟨hpos,?_⟩
  have he : t^(log R/log t) = R := by
    rw [rpow_def_of_pos ht',mul_div_cancel₀ _ (log_pos ht).ne',exp_log hpos]
  have hw := (h.saving_tests hp hT hc hK hc₀ hc₁ hβ).1
  obtain ⟨hl,hu⟩ := hw.enclose (a := log R/log t) (b := log R/log t) ht (fun ν hν => by
    rw [he,hr.common_value hν ht' hR]
    exact ⟨le_rfl,le_rfl⟩)
  apply (h.squeeze hp hT hc hc₀ hc₁).mp
  intro k hk
  obtain ⟨hl',hu'⟩ := h.sandwich hp hT hc hk
  exact Set.mem_singleton_iff.mpr (le_antisymm (hu'.trans hu) (hl.trans hl'))

end FPP3
