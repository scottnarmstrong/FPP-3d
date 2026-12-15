module

public import FPP3.Prism.BlockLocal
public import FPP3.Prism.SlopeMeasurable
public import FPP3.Prism.HeatMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability of the linear and nonlinear terms across observations
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J B : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {H : Ω → (ι → ℝ) → ℝ}

theorem measurable_blockCoefficient (hm : Measurable (Function.uncurry H)) (J : Finset ι) :
    Measurable (fun z => blockCoefficient J (H z)) := by
  refine Measurable.of_eval fun i => ?_
  by_cases h : i ∈ J
  · simp only [blockCoefficient_mem h]
    exact (measurable_pi_apply i).comp (measurable_parametric_first hm)
  simp only [blockCoefficient_out h]
  exact measurable_const

theorem measurable_blockEnergy (hm : Measurable (Function.uncurry H)) (J : Finset ι) :
    Measurable (fun z => blockEnergy J (H z)) :=
  Finset.measurable_sum J fun i _ =>
    ((measurable_pi_apply i).comp (measurable_parametric_first hm)).pow_const _

theorem measurable_blockLinear (hm : Measurable (Function.uncurry H)) (J : Finset ι) :
    Measurable (Function.uncurry (fun w => blockLinear J (H w))) := by
  have hh := measurable_parametric_first hm
  change Measurable (fun z : Ω × (ι → ℝ) => blockLinear J (H z.1) z.2)
  simp only [blockLinear_apply]
  exact Finset.measurable_sum J fun i _ =>
    ((measurable_pi_apply i).comp measurable_snd).mul
      (((measurable_pi_apply i).comp hh).comp measurable_fst)

theorem measurable_blockRemainder (hm : Measurable (Function.uncurry H)) (J : Finset ι) :
    Measurable (Function.uncurry (fun w => blockRemainder J (H w))) :=
  hm.sub (measurable_blockLinear hm J)

theorem blockRemainder_integrable {P : Measure Ω} [IsFiniteMeasure P]
    (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w)) (J B : Finset ι) (h : ℕ) :
    Integrable (fun w => heatMoment B h (blockRemainder J (H w))) P :=
  heatMoment_integrable (measurable_blockRemainder hm J) (by positivity)
    (fun w => blockRemainder_lip hL (hf w) J) B h

end FPP3
