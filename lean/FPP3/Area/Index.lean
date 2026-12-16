module

public import FPP3.Area.Scarcity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Disjoint paths and the upper index of fluctuations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- Upper bounds on arbitrarily small scales suffice. -/
def TripleEstimate (ν : ProbabilityMeasure RealField) (a j : ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ᶠ h in 𝓝[>] (0:ℝ), FewTriples ν a j δ h

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField} {T K ρ j κ : ℝ}

theorem SpaceTimeLimits.triple_exponent (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) (hr : Reversible ν)
    (he : FieldExponent ν κ) (hf : TripleEstimate ν a j) :
    (j+1-a) * κ ≤ 1+a := by
  by_contra! hbad
  let δ := ((j+1-a)*κ - (1+a))/4
  have hd : 0 < δ := by unfold δ; linarith only [hbad]
  have hx : 1+a+2*δ < (j+1-a)*κ := by unfold δ; linarith only [hbad]
  have hh := (he.1.2.const_mul (j+1-a)).eventually (lt_mem_nhds hx)
  have ht : ∀ᶠ h : ℝ in 𝓝[>] 0, h < 1 :=
    (eventually_lt_nhds zero_lt_one).filter_mono nhdsWithin_le_nhds
  have hs : ∀ᶠ h : ℝ in 𝓝[>] 0, 0 < h := self_mem_nhdsWithin
  obtain ⟨h,⟨⟨hs,ht⟩,hh⟩,hf⟩ := (((hs.and ht).and hh).and_frequently (hf δ hd)).exists
  exact (cut_test_log hs ht ((hl.profile hν).positive hs)
    (hl.cut_test hK hν hr hs ht hf)).not_gt hh

/-- One law controls the upper growth index. It is the same law for all
choices of the size of the starting triangle and the proposed power. -/
theorem SpaceTimeLimits.triple_index (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hK : 0 < K)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hr : ∀ n, Reversible (V n)) :
    ∃ ν : ProbabilityMeasure RealField, IsScalingLimit V ν ∧
      FieldExponent ν (upperIndex A) ∧
      ∀ a j, TripleEstimate ν a j → (j+1-a) * upperIndex A ≤ 1+a := by
  obtain ⟨ν,hν,_,he⟩ := (hl.extremes hp hT hc hc₀ hc₁).2 (upperIndex A) (by simp)
  exact ⟨ν,hν,he,fun _ _ hf => hl.triple_exponent hK hν (hν.reversible hr) he hf⟩

end FPP3
