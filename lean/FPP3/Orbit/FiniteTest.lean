module

public import FPP3.Orbit.Corrections
public import FPP3.Orbit.FiniteWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An exact finite-label criterion for strict bounds on the indices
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

/-- A rational interval strictly contains both indices if and only if there
is a finite set of labels obeying the indicated inequalities at every
doubling. Finding the permissible transitions still requires estimates on
the limiting laws. -/
theorem SpaceTimeLimits.finite_windows (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ∀ Q, IsScalingLimit V Q → IsScalingLimit V (zoomTwo Q))
    (p q r : ℕ) (hr : 0 < r) :
    (p/(r:ℝ) < lowerIndex A ∧ upperIndex A < q/(r:ℝ)) ↔
      FiniteWindows (IsScalingLimit V) zoomTwo (fun Q => savingRatio Q 2) p q r := by
  have hs : ∀ Q, IsScalingLimit V Q → 0 < savingRatio Q 2 :=
    fun Q hQ => (h.saving_ratios hp hK hc₀ hc₁ hβ).positive hQ (by norm_num)
  have he (Q : ProbabilityMeasure RealField) (_ : IsScalingLimit V Q) :
      savingChange Q 1 = log (savingRatio Q 2) / log 2 := by rw [savingChange,pow_one]
  constructor
  · rintro ⟨hl,hu⟩
    obtain ⟨a,ha,ha'⟩ := exists_between hl
    obtain ⟨b,hb',hb⟩ := exists_between hu
    obtain ⟨_,_,_,_,hf⟩ := h.finite_correction hp hT hc hK hc₀ hc₁ hβ hz ha' hb'
    exact hf.windows hz hs he hr ha hb
  intro hw
  obtain ⟨_,_,a,b,ha,hb,hf⟩ := hw.correct hs he hr
  obtain ⟨hl,hu⟩ := h.corrected_bounds hp hT hc hK hc₀ hc₁ hβ hz hf
  exact ⟨ha.trans_le hl,hu.trans_lt hb⟩

end FPP3
