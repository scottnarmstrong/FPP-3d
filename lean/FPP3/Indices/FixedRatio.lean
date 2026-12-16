module

public import FPP3.Indices.BiasRatios
public import FPP3.Indices.Squeeze
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A single-ratio criterion for the exponent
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

/-- No strictness or uniform slack in the observed ratios is required. -/
theorem PowerTests.enclose {lo hi : ℝ} (h : PowerTests V B lo hi) (ht : 1 < t)
    (hh : ∀ ν, IsScalingLimit V ν → t^a ≤ B ν t ∧ B ν t ≤ t^b) :
    a ≤ lo ∧ hi ≤ b := by
  constructor
  · by_contra! hbad
    obtain ⟨q,hq,ha⟩ := exists_between hbad
    have hh' : q < lo := (h.1 q).mpr
      ⟨t,ht,fun ν hν => (rpow_lt_rpow_of_exponent_lt ht ha).trans_le (hh ν hν).1⟩
    exact hq.not_ge hh'.le
  by_contra! hbad
  obtain ⟨q,hb,hq⟩ := exists_between hbad
  have hh' : hi < q := (h.2 q).mpr
    ⟨t,ht,fun ν hν => (hh ν hν).2.trans_lt (rpow_lt_rpow_of_exponent_lt ht hb)⟩
  exact hq.not_ge hh'.le

/-- Only one number from each limiting law is needed, the ratio of
expected centered costs at times t and 1, for a single fixed t > 1. -/
theorem SpaceTimeLimits.fixed_ratio (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁)
    (ht : 1 < t) (hfixed : ∀ ν, IsScalingLimit V ν → biasRatio ν t = t^κ) :
    (lowerIndex A = κ ∧ upperIndex A = κ) ∧
    Tendsto (fun n => log (A n) / log n) atTop (𝓝 κ) ∧
    ∀ ν, IsScalingLimit V ν → FieldExponent ν κ := by
  obtain ⟨hl,hu⟩ := (h.bias_tests hp hT hc hc₀ hc₁).enclose (a := κ) (b := κ) ht
    (fun ν hν => ⟨(hfixed ν hν).ge,(hfixed ν hν).le⟩)
  apply (h.squeeze hp hT hc hc₀ hc₁).mp
  intro k hk
  obtain ⟨hl',hu'⟩ := h.sandwich hp hT hc hk
  exact Set.mem_singleton_iff.mpr (le_antisymm (hu'.trans hu) (hl.trans hl'))

end FPP3
