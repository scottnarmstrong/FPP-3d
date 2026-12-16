module

public import FPP3.Indices.FieldExponent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The two growth indices occur in subsequential field limits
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

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField} {ρ κ : ℝ}

def IsScalingLimit (V : ℝ → ProbabilityMeasure RealField) (ν : ProbabilityMeasure RealField) : Prop :=
  ∃ L : ℕ → ℝ, Tendsto L atTop atTop ∧ Tendsto (fun j => V (L j)) atTop (𝓝 ν)

theorem SpaceTimeLimits.select (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁)
    (he : ∃ p : ℕ → ℝ, SlopeCenters (logProfile A) κ p) :
    ∃ ν : ProbabilityMeasure RealField, IsScalingLimit V ν ∧
      variance (realOrigin zero_lt_one) (ν : Measure RealField) = 1 ∧ FieldExponent ν κ := by
  obtain ⟨p,hp'⟩ := he
  let L (n) := exp (p n)
  have hL : Tendsto L atTop atTop := tendsto_exp_atTop.comp hp'.1
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 L hL
  have ht := hL.comp hτ.tendsto_atTop
  obtain ⟨hprofile,hlim,_⟩ := h.2.2 (L ∘ τ) Q ht hQ
  refine ⟨Q,⟨L ∘ τ,ht,hQ⟩,hprofile.1,hprofile.exponent hc₀ hc₁ ?_⟩
  apply hp'.limit (fun t h => hp.positive h) hτ (fun t h => hprofile.positive h)
  intro t ht
  rw [limitAmplitude,dite_eq_left ht]
  exact (hlim t ht).1

theorem SpaceTimeLimits.extremes (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    (α ≤ lowerIndex A ∧ lowerIndex A ≤ upperIndex A ∧ upperIndex A ≤ β) ∧
    ∀ κ ∈ ({lowerIndex A,upperIndex A} : Set ℝ),
      ∃ ν : ProbabilityMeasure RealField, IsScalingLimit V ν ∧
        variance (realOrigin zero_lt_one) (ν : Measure RealField) = 1 ∧ FieldExponent ν κ := by
  obtain ⟨hbound,hlo,hhi⟩ := hp.extremes hT hc
  refine ⟨hbound,fun k hk => ?_⟩
  rcases Set.mem_insert_iff.mp hk with rfl | hk
  · exact h.select hp hc₀ hc₁ hlo
  rw [Set.mem_singleton_iff.mp hk]
  exact h.select hp hc₀ hc₁ hhi

end FPP3
