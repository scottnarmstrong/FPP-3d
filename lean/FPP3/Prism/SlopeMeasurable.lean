module

public import FPP3.Prism.SlopeTest
public import FPP3.Prism.ConditionalDisplacement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable choices of a slope displacement
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    {F : Ω → (ι → ℝ) → ℝ} {W v : Ω → ι → ℝ}

theorem measurable_parametric_first (hf : Measurable (Function.uncurry F)) :
    Measurable (fun z => normalFirst (F z)) := by
  refine Measurable.of_eval fun i => ?_
  have hi := hf.mul ((measurable_pi_apply i).comp measurable_snd)
  exact hi.stronglyMeasurable.integral_prod_right'.measurable

theorem measurable_slopeError (hf : Measurable (Function.uncurry F)) (hw : Measurable W) (B : Finset ι) :
    Measurable (fun z => slopeError B (F z) (W z)) := by
  have hh := measurable_parametric_first hf
  exact Finset.measurable_sum B fun i _ =>
    (((measurable_pi_apply i).comp hh).sub ((measurable_pi_apply i).comp hw)).pow_const _

theorem measurable_slopeProbe (hf : Measurable (Function.uncurry F)) (hw : Measurable W) (B : Finset ι) (ε : ℝ) :
    Measurable (fun z => slopeProbe B (F z) (W z) ε) := by
  have hh := measurable_parametric_first hf
  refine Measurable.of_eval fun i => ?_
  by_cases h : i ∈ B
  · simp only [slopeProbe,indicator_of_mem (show i ∈ (↑B : Set ι) from h)]
    exact (((measurable_pi_apply i).comp hh).sub ((measurable_pi_apply i).comp hw)).const_mul _
  simp only [slopeProbe_zero h]
  exact measurable_const

theorem measurable_penalizedDisplacement (hf : Measurable (Function.uncurry F))
    (hv : Measurable v) (K : ℝ) :
    Measurable (fun z : Ω × (ι → ℝ) => penalizedDisplacement K (F z.1) (v z.1) z.2) := by
  have hh : Measurable (fun z => (∑ i, v z i^2)) :=
    Finset.measurable_sum _ fun i _ => ((measurable_pi_apply i).comp hv).pow_const _
  exact (measurable_parametric_forward hf hv).sub ((hh.comp measurable_fst).const_mul _)

end FPP3
