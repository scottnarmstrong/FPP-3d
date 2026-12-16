module

public import FPP3.Indices.DyadicTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Variance and mean bias have the same dyadic tests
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

variable {Y : ProbabilityMeasure RealField → ℕ → ℝ} {lo hi : ℝ}

theorem DyadicTests.enclose (h : DyadicTests V Y lo hi)
    (hh : ∀ ν, IsScalingLimit V ν → ∃ n, 0 < n ∧ a ≤ Y ν n ∧ Y ν n ≤ b) :
    a ≤ lo ∧ hi ≤ b := by
  constructor
  · by_contra! hbad
    obtain ⟨q,hq,ha⟩ := exists_between hbad
    apply hq.not_ge
    apply le_of_lt
    apply (h.1 q).mpr
    intro ν hν
    obtain ⟨n,hn,hl,_⟩ := hh ν hν
    exact ⟨n,hn,ha.trans_le hl⟩
  by_contra! hbad
  obtain ⟨q,hb,hq⟩ := exists_between hbad
  apply hq.not_ge
  apply le_of_lt
  apply (h.2 q).mpr
  intro ν hν
  obtain ⟨n,hn,_,hu⟩ := hh ν hν
  exact ⟨n,hn,hu.trans_lt hb⟩

theorem SpaceTimeLimits.variance_dyadic (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) :
    DyadicTests V (dyadicSlope limitAmplitude) (lowerIndex A) (upperIndex A) := by
  obtain ⟨_,hl,hu⟩ := hp.sharp hT hc
  exact (h.ratios hp).dyadic_tests h _ _ hl hu

theorem SpaceTimeLimits.bias_dyadic (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    DyadicTests V (dyadicSlope biasRatio) (lowerIndex A) (upperIndex A) := by
  obtain ⟨_,hl,hu⟩ := hp.sharp hT hc
  obtain ⟨D,hD,he⟩ := log_profile_difference (h.ratios hp).1
    (by positivity) (h.bias_window hc₀ hc₁)
  refine (h.bias_ratios hp hc₀ hc₁).dyadic_tests h _ _ (hl.transfer hD ?_) (hu.transfer hD he)
  filter_upwards [he] with x hx
  rwa [neg_sub_neg,abs_sub_comm]

end FPP3
