module

public import FPP3.Orbit.TurningTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A conditional identification using two successive changes of scale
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

theorem SpaceTimeLimits.common_limit {G : ProbabilityMeasure RealField → ℝ}
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hf : FollowsScale V F G)
    (he : ∀ Q, IsScalingLimit V Q → G Q = R) :
    Tendsto F atTop (𝓝 R) := by
  refine Metric.tendsto_nhds.mpr ?_
  intro ε hε
  by_contra hb
  rw [eventually_atTop] at hb
  push Not at hb
  choose L hL hx using fun n : ℕ => hb (n:ℝ)
  have hl := tendsto_atTop_mono hL tendsto_natCast_atTop_atTop
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 _ hl
  have ht := hl.comp hτ.tendsto_atTop
  have hh := hf (L ∘ τ) Q ht hQ
  rw [he Q ⟨L ∘ τ,ht,hQ⟩] at hh
  obtain ⟨j,hj⟩ := (Metric.tendsto_nhds.mp hh ε hε).exists
  exact (hx (τ j)).not_gt hj

/-- This hypothesis compares two outputs of the doubling operation. It
requires pointwise strict inequalities only when the later output misses
the proposed value. It is not asserted for the original model. -/
def TurningAt (V : ℝ → ProbabilityMeasure RealField) (R : ℝ) : Prop :=
  ∀ Q, ReachedSheet V Q →
    (fourSheetRatio (doubleSheet Q) < R → fourSheetRatio Q < fourSheetRatio (doubleSheet Q)) ∧
    (R < fourSheetRatio (doubleSheet Q) → fourSheetRatio (doubleSheet Q) < fourSheetRatio Q)

theorem SpaceTimeLimits.turning_exponent (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (ha : SheetAncestors V) (hw : TurningAt V R) :
    Tendsto (fun n => midpointSaving m (2*n) / midpointSaving m n) atTop (𝓝 R) ∧
    0 < R ∧ (lowerIndex A = log R / log 2 ∧ upperIndex A = log R / log 2) ∧
    Tendsto (fun n => log (A n) / log n) atTop (𝓝 (log R / log 2)) ∧
    ∀ Q, IsScalingLimit V Q → FieldExponent Q (log R / log 2) := by
  have he := (h.turning_test hp hK hc₀ hc₁ hβ hs ha (a := R) (b := R)).mpr hw
  have hlim : Tendsto (fun n => midpointSaving m (2*n) / midpointSaving m n) atTop (𝓝 R) := by
    refine h.common_limit (G := fun Q => savingRatio Q 2) ?_ ?_
    · exact fun _ _ hL hQ => ((h.saving_ratios hp hK hc₀ hc₁ hβ).2 _ _ hL hQ _
        (by norm_num : (0:ℝ) < 2)).2
    intro Q hQ
    have hm := he (sheetState Q) ⟨Q,hQ,rfl⟩
    rw [← (hs Q hQ).2.2.2.1]
    exact le_antisymm hm.2 hm.1
  exact ⟨hlim,h.saving_exponent hp hT hc hK hc₀ hc₁ hβ (by norm_num : (1:ℝ) < 2) hlim⟩

end FPP3
