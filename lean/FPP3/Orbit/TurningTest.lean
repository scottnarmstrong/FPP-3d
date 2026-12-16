module

public import FPP3.Orbit.CompactRatios
public import FPP3.Orbit.AdjustedRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Testing only the largest and smallest one-step responses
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

/-- A sheet law giving an extreme value at the output of one step can
always be chosen. The maximum and minimum may have different inputs. -/
theorem SheetAncestors.extremes (hs : SheetAncestors V)
    (hc : IsCompact (sheetValues V)) (hn : (sheetValues V).Nonempty) :
    ∃ Q R, ReachedSheet V Q ∧ ReachedSheet V R ∧
      ∀ S, ReachedSheet V S →
        fourSheetRatio (doubleSheet Q) ≤ fourSheetRatio S ∧
          fourSheetRatio S ≤ fourSheetRatio (doubleSheet R) := by
  obtain ⟨_,⟨U,hU,rfl⟩,hl⟩ := hc.exists_isMinOn hn continuous_id.continuousOn
  obtain ⟨_,⟨W,hW,rfl⟩,hu⟩ := hc.exists_isMaxOn hn continuous_id.continuousOn
  obtain ⟨Q,hQ,hq⟩ := hs U hU 1
  obtain ⟨R,hR,hr⟩ := hs W hW 1
  rw [Function.iterate_one] at hq hr
  refine ⟨Q,R,hQ,hR,?_⟩
  intro S hS
  have hm : fourSheetRatio S ∈ sheetValues V := ⟨S,hS,rfl⟩
  rw [hq,hr]
  exact ⟨hl hm,hu hm⟩

/-- Only candidates that move outwards need to be tested. No uniform
rate of contraction or differentiability is required. -/
theorem SpaceTimeLimits.turning_test (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (ha : SheetAncestors V) :
    (∀ Q, ReachedSheet V Q → fourSheetRatio Q ∈ Icc a b) ↔
      ∀ Q, ReachedSheet V Q →
        (fourSheetRatio (doubleSheet Q) < a →
          fourSheetRatio Q < fourSheetRatio (doubleSheet Q)) ∧
        (b < fourSheetRatio (doubleSheet Q) →
          fourSheetRatio (doubleSheet Q) < fourSheetRatio Q) := by
  constructor
  · intro hh Q hQ
    obtain ⟨hl,hu⟩ := hh _ (hs.step hQ).1
    exact ⟨fun hbad => (hl.not_gt hbad).elim,fun hbad => (hu.not_gt hbad).elim⟩
  intro hh
  obtain ⟨hb,hn⟩ := h.compact_ratios hp hK hc₀ hc₁ hβ hs
  obtain ⟨Q,R,hQ,hR,hw⟩ := ha.extremes hb hn
  have hl : a ≤ fourSheetRatio (doubleSheet Q) := by
    by_contra! hbad
    exact (hw Q hQ).1.not_gt ((hh Q hQ).1 hbad)
  have hu : fourSheetRatio (doubleSheet R) ≤ b := by
    by_contra! hbad
    exact (hw R hR).2.not_gt ((hh R hR).2 hbad)
  exact fun S hS => ⟨hl.trans (hw S hS).1,(hw S hS).2.trans hu⟩

end FPP3
