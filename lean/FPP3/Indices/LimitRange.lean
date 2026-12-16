module

public import FPP3.Indices.SelectedLaws
public import FPP3.Indices.LimitSandwich
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Extremal values among exponents of all limiting laws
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

/-- Only the behavior at infinity of the variance profile enters this set. -/
def scalingExponents (V : ℝ → ProbabilityMeasure RealField) : Set ℝ :=
  {κ | ∃ ν : ProbabilityMeasure RealField, IsScalingLimit V ν ∧
    Tendsto (fun t => log (limitAmplitude ν t) / log t) atTop (𝓝 κ)}

theorem SpaceTimeLimits.sandwich (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hk : κ ∈ scalingExponents V) : lowerIndex A ≤ κ ∧ κ ≤ upperIndex A := by
  obtain ⟨Q,⟨L,hL,hQ⟩,hexp⟩ := hk
  have ha : α ∈ lowerPowers A :=
    ⟨T,c,hT,hc,fun m n hm hmn => (hp m hm n hmn).2.1⟩
  have hb : β ∈ upperPowers A :=
    ⟨T,c⁻¹,hT,inv_pos.mpr hc,fun m n hm hmn => (hp m hm n hmn).2.2⟩
  have hlim (t : ℝ) (ht : 0 < t) :
      Tendsto (fun j => A (t * L j) / A (L j)) atTop (𝓝 (limitAmplitude Q t)) := by
    rw [limitAmplitude,dite_eq_left ht]
    exact ((h.2.2 L Q hL hQ).2.1 t ht).1
  exact ⟨csSup_le ⟨α,ha⟩ (fun _ hx => (limit_sandwich hx hb hL hlim hexp).1),
    le_csInf ⟨β,hb⟩ (fun _ hx => (limit_sandwich ha hx hL hlim hexp).2)⟩

theorem SpaceTimeLimits.range (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    IsLeast (scalingExponents V) (lowerIndex A) ∧
      IsGreatest (scalingExponents V) (upperIndex A) := by
  have hs := (h.extremes hp hT hc hc₀ hc₁).2
  have he (k) (hk : k ∈ ({lowerIndex A,upperIndex A} : Set ℝ)) : k ∈ scalingExponents V := by
    obtain ⟨ν,hν,_,he⟩ := hs k hk
    exact ⟨ν,hν,he.1.1⟩
  exact ⟨⟨he _ (by simp),fun _ h' => (h.sandwich hp hT hc h').1⟩,
    ⟨he _ (by simp),fun _ h' => (h.sandwich hp hT hc h').2⟩⟩

end FPP3
