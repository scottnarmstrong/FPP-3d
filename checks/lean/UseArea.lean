module

public import FPP3.Area.Continuum

/-!
# Consequences of proposed upper bounds for three disjoint paths

The three-path assumptions are open. Either one of the first two
estimates suffices. The last two address only the upper bound at 7/29.
-/

public section

open MeasureTheory FPP3

namespace Example3D

variable {V : ℝ → ProbabilityMeasure RealField} {A m : ℝ → ℝ}
    {T K c c₀ c₁ α β ρ : ℝ}

section Paths

variable (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hK : 0 < K)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hr : ∀ n, Reversible (V n))

include hl hp hT hc hK hc₀ hc₁ hr

theorem path_tests :
    ∃ ν : ProbabilityMeasure RealField, IsScalingLimit V ν ∧
      (TripleEstimate ν 0 3 → upperIndex A ≤ 1/4) ∧
      (TripleEstimate ν 1 8 → upperIndex A ≤ 1/4) ∧
      (TripleEstimate ν 0 (22/7) → upperIndex A ≤ 7/29) ∧
      (TripleEstimate ν 1 (58/7) → upperIndex A ≤ 7/29) := by
  obtain ⟨ν,hν,_,hh⟩ := hl.triple_index hp hT hc hK hc₀ hc₁ hr
  refine ⟨ν,hν,?_,?_,?_,?_⟩ <;> intro he <;> linarith only [hh _ _ he]

end Paths

end Example3D
