module

public import FPP3.Indices.ProfileTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Two exact tests for a strict improvement of the power interval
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

variable {F : ℝ → ℝ}

/-- The two tests can use different ratios. In each test one ratio has
to work for all the field limits of the given model. -/
def PowerTests (V : ℝ → ProbabilityMeasure RealField)
    (B : ProbabilityMeasure RealField → ℝ → ℝ) (lo hi : ℝ) : Prop :=
  (∀ a : ℝ, a < lo ↔ ∃ t : ℝ, 1 < t ∧ ∀ ν, IsScalingLimit V ν → t^a < B ν t) ∧
  ∀ b : ℝ, hi < b ↔ ∃ t : ℝ, 1 < t ∧ ∀ ν, IsScalingLimit V ν → B ν t < t^b

theorem LimitRatios.tests (h : LimitRatios V F B)
    (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (lo hi : ℝ)
    (hlo : SharpSlope (fun x => -logProfile F x) (-lo))
    (hhi : SharpSlope (logProfile F) hi) : PowerTests V B lo hi := by
  have hn : SharpSlope (fun x => (-1:ℝ) * logProfile F x) ((-1)*lo) := by
    simpa only [neg_one_mul] using hlo
  have hp : SharpSlope (fun x => (1:ℝ) * logProfile F x) (1*hi) := by
    simpa only [one_mul] using hhi
  constructor
  · intro a
    have hh := h.test hl hn (-a)
    simp only [neg_mul,one_mul,neg_lt_neg_iff] at hh
    rw [hh]
    refine exists_congr fun t => and_congr_right fun ht => ?_
    have ht' := zero_lt_one.trans ht
    refine forall_congr' fun ν => forall_congr' fun hν => ?_
    rw [← log_rpow ht',log_lt_log_iff (rpow_pos_of_pos ht' _) (h.positive hν ht')]
  intro b
  have hh := h.test hl hp b
  simp only [one_mul] at hh
  rw [hh]
  refine exists_congr fun t => and_congr_right fun ht => ?_
  have ht' := zero_lt_one.trans ht
  refine forall_congr' fun ν => forall_congr' fun hν => ?_
  rw [← log_rpow ht',log_lt_log_iff (h.positive hν ht') (rpow_pos_of_pos ht' _)]

theorem SpaceTimeLimits.variance_tests (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) :
    PowerTests V limitAmplitude (lowerIndex A) (upperIndex A) := by
  obtain ⟨_,hl,hu⟩ := hp.sharp hT hc
  exact (h.ratios hp).tests h _ _ hl hu

end FPP3
