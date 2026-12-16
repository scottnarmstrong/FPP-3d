module

public import FPP3.Orbit.SheetDynamics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Finite tests require only the normalized sheet law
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

variable {φ : Measure BraidSlice → ℝ} {D : ℝ}

/-- Any correction on the space of sheet laws can be pulled back to a
correction on the full laws. -/
theorem SheetDynamics.pull (h : SheetDynamics V)
    (hf : CorrectedStep (ReachedSheet V) doubleSheet sheetChange φ D a b) :
    CorrectedStep (IsScalingLimit V) zoomTwo savingChange (φ ∘ sheetState) D a b := by
  intro ν hν
  have hQ : ReachedSheet V (sheetState ν) := ⟨ν,hν,rfl⟩
  obtain ⟨_,_,_,hr,hd⟩ := h ν hν
  have ht := hf _ hQ
  rw [sheetChange_one,hr,hd] at ht
  rw [savingChange,pow_one]
  exact ht

/-- All the future ratios needed for the finite correction can be
computed from the initial sheet law by min-plus composition. -/
theorem SpaceTimeLimits.sheet_correction (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (ha : a < lowerIndex A) (hb : upperIndex A < b) :
    ∃ (k : ℕ) (D : ℝ), 0 < k ∧ 0 ≤ D ∧ CorrectedStep (ReachedSheet V)
      doubleSheet sheetChange (orbitAverage sheetChange k) D a b := by
  have hz := fun Q hQ => (hs Q hQ).1
  have ho := h.saving_orbit hp hK hc₀ hc₁ hβ hz
  obtain ⟨a',haa,ha'⟩ := exists_between ha
  obtain ⟨b',hb',hbb⟩ := exists_between hb
  obtain ⟨C,_,hw⟩ := h.saving_growth hp hT hc hK hc₀ hc₁ hβ ha' hb'
  refine hs.orbit.correct (C := C) haa hbb ?_
  rintro n Q ⟨ν,hν,rfl⟩
  rw [hs.total ho hν]
  exact hw n _ hν

theorem SpaceTimeLimits.sheet_windows (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (p q r : ℕ) (hr : 0 < r) :
    (p/(r:ℝ) < lowerIndex A ∧ upperIndex A < q/(r:ℝ)) ↔
      FiniteWindows (ReachedSheet V) doubleSheet fourSheetRatio p q r := by
  have he (Q : Measure BraidSlice) (_ : ReachedSheet V Q) := sheetChange_one Q
  have hr' := fun Q (hQ : ReachedSheet V Q) => (hs.step hQ).2.2
  constructor
  · rintro ⟨hl,hu⟩
    obtain ⟨a,ha,ha'⟩ := exists_between hl
    obtain ⟨b,hb',hb⟩ := exists_between hu
    obtain ⟨_,_,_,_,hf⟩ := h.sheet_correction hp hT hc hK hc₀ hc₁ hβ hs ha' hb'
    exact hf.windows (fun _ hQ => (hs.step hQ).1) hr' he hr ha hb
  intro hw
  obtain ⟨_,_,a,b,ha,hb,hf⟩ := hw.correct hr' he hr
  obtain ⟨hl,hu⟩ := h.corrected_bounds hp hT hc hK hc₀ hc₁ hβ
    (fun Q hQ => (hs Q hQ).1) (hs.pull hf)
  exact ⟨ha.trans_le hl,hu.trans_lt hb⟩

end FPP3
