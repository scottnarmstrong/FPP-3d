module

public import FPP3.Scaling.SpaceTimeLimits
public import FPP3.Indices.Extremes
public import FPP3.Indices.Comparable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The exponent of a field at small and at large durations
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

/-- Values at nonpositive arguments play no role in either limit. -/
noncomputable def limitAmplitude (ν : ProbabilityMeasure RealField) (t : ℝ) : ℝ :=
  if ht : 0 < t then fieldFluctuation ν ht else 0

noncomputable def limitBias (ν : ProbabilityMeasure RealField) (t : ℝ) : ℝ :=
  if ht : 0 < t then fieldBias ν ht else 0

noncomputable def limitRadius (ν : ProbabilityMeasure RealField) (t : ℝ) : ℝ :=
  if ht : 0 < t then fieldRadius ν ht else 0

def FieldExponent (ν : ProbabilityMeasure RealField) (κ : ℝ) : Prop :=
  PowerAtBothEnds (limitAmplitude ν) κ ∧ PowerAtBothEnds (limitBias ν) κ ∧
    PowerAtBothEnds (limitRadius ν) κ

theorem ProfileBounds.positive (h : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t) :
    0 < limitAmplitude ν t := by
  rw [limitAmplitude,dite_eq_left ht]
  exact (h.2 t ht).1

theorem ProfileBounds.exponent {κ : ℝ} (h : ProfileBounds ν c c₀ c₁ α β)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁)
    (hA : LogApproximation (limitAmplitude ν) κ) :
    FieldExponent ν κ := by
  have ha (t) (ht : 0 < t) := h.positive ht
  have ht₂ : (0:ℝ) < √2 := by positivity
  refine ⟨hA.ends,(hA.compare (div_pos hc₁ ht₂) (div_pos (by norm_num : (0:ℝ)<2) hc₀)
    ha ?_).ends,(hA.compare (div_pos zero_lt_one ht₂) (div_pos zero_lt_one hc₀) ha ?_).ends⟩
  · intro t ht
    obtain ⟨_,_,_,hl,hu,_⟩ := h.2 t ht
    rw [limitAmplitude,limitBias,dite_eq_left ht,dite_eq_left ht,div_mul_eq_mul_div,div_mul_eq_mul_div,
      div_le_iff₀ ht₂,le_div_iff₀ hc₀]
    exact ⟨by rwa [mul_comm _ (√2)],by rwa [mul_comm _ c₀]⟩
  intro t ht
  obtain ⟨_,hl,hu,_⟩ := h.2 t ht
  rw [limitAmplitude,limitRadius,dite_eq_left ht,dite_eq_left ht,div_mul_eq_mul_div,div_mul_eq_mul_div,
    div_le_iff₀ ht₂,le_div_iff₀ hc₀,one_mul]
  exact ⟨by rwa [mul_comm _ (√2)],by rwa [mul_comm _ c₀]⟩

end FPP3
