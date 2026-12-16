module

public import FPP3.Layer.Cover
public import FPP3.Layer.Visibility
public import FPP3.Slow.SlowFast

/-!
# A localized measurable exceptional event
-/

public section

open MeasureTheory Set

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ H ε ζ Λ δ : ℝ}

theorem SlowBase.layer_exceptional (hν : SlowBase ν ρ)
    (hf : SlowFastCrossing ν H ε ζ δ Λ) (o : ℚ) (z : BraidSpace) :
    ∃ B, MeasurableSet B ∧ (ν : Measure RationalField).real B ≤ δ * unitTail ν H ∧
      (∀ X, translateRational 0 z X ∈ fastFailure o H ε ζ → X ∈ B) ∧
      ∀ s t : ℝ, ∀ E : Set BraidSpace, t ≤ (o : ℝ) ∨ ((o + 1 : ℚ) : ℝ) ≤ s →
        MeasurableSet[exteriorInfo s t E] B := by
  let f := restrictRational o (o + 1 : ℚ)
  obtain ⟨D, hD, hsub, hμ⟩ := layer_observation_cover (ν : Measure RationalField)
    (restrictRational_continuous o (o + 1 : ℚ)) (fastFailure o H ε ζ)
  rw [layer_failure_restrict] at hμ
  have hm : MeasurableSet (f ⁻¹' D) :=
    hD.preimage (restrictRational_continuous _ _).measurable
  have hg := hν.stationary 0 z
  refine ⟨translateRational 0 z ⁻¹' (f ⁻¹' D), hm.preimage hg.measurable, ?_, ?_, ?_⟩
  · rw [Measure.real, hg.measure_preimage hm.nullMeasurableSet]
    exact hμ.trans (hf o).1
  · intro X hx
    apply hsub
    change translateRational 0 z X ∈ restrictRational o (o + 1 : ℚ) ⁻¹' fastFailure o H ε ζ
    rwa [layer_failure_restrict]
  intro s t E hd
  have he : translateRational 0 z ⁻¹' (f ⁻¹' D) = f ⁻¹' (translateRational 0 z ⁻¹' D) := by
    ext X
    simp only [mem_preimage, f, layer_translate_restrict]
  rw [he]
  exact layer_exterior_restriction E hd (hD.preimage hg.measurable)

end FPP3
