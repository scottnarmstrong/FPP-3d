module

public import FPP3.Orbit.SheetWindows
public import FPP3.Orbit.Rates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A numerical bracket from bounds on the four-sheet ratio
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

variable {φ : Measure BraidSlice → ℝ} {D : ℝ} {Q : Measure BraidSlice}

noncomputable def adjustedRatio (φ : Measure BraidSlice → ℝ) (Q : Measure BraidSlice) : ℝ :=
  fourSheetRatio Q * (2:ℝ)^(φ (doubleSheet Q) - φ Q)

theorem adjusted_ratio_log (φ : Measure BraidSlice → ℝ) (hQ : 0 < fourSheetRatio Q) :
    log (adjustedRatio φ Q) / log 2 =
      sheetChange Q 1 + φ (doubleSheet Q) - φ Q := by
  rw [adjustedRatio,log_mul hQ.ne' (by positivity),log_rpow (by norm_num : (0:ℝ) < 2),
    add_div,mul_div_cancel_right₀ _ (log_pos (by norm_num : (1:ℝ) < 2)).ne',sheetChange_one]
  ring

theorem SpaceTimeLimits.adjusted_bounds (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (ha : 0 < a)
    (hf : ∀ Q, ReachedSheet V Q → |φ Q| ≤ D ∧ adjustedRatio φ Q ∈ Icc a b) :
    log a/log 2 ≤ lowerIndex A ∧ upperIndex A ≤ log b/log 2 := by
  refine h.corrected_bounds hp hT hc hK hc₀ hc₁ hβ (fun _ hQ => (hs _ hQ).1)
    (hs.pull (φ := φ) (D := D) ?_)
  intro Q hQ
  obtain ⟨hb,hl,hu⟩ := hf Q hQ
  have he := ha.trans_le hl
  rw [← adjusted_ratio_log φ (hs.step hQ).2.2,mem_Icc,
    log_two_mono ha he,log_two_mono he (he.trans_le hu)]
  exact ⟨hb,hl,hu⟩

/-- This is a sufficient condition. The ratio estimates are hypotheses. -/
theorem SpaceTimeLimits.narrow_test (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V)
    (hf : ∀ Q, ReachedSheet V Q → |φ Q| ≤ D ∧ adjustedRatio φ Q ∈ Icc (1181/1000) (5913/5000)) :
    24/100 < lowerIndex A ∧ upperIndex A < 242/1000 := by
  obtain ⟨hl,hu⟩ := h.adjusted_bounds hp hT hc hK hc₀ hc₁ hβ hs (by norm_num) hf
  exact ⟨narrow_bracket.1.trans_le hl,hu.trans_lt narrow_bracket.2⟩

end FPP3
