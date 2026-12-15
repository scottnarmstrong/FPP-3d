module

public import FPP3.Braids.DensePairLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weak convergence tested on products of bounded continuous functions
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped ENNReal Topology BoundedContinuousFunction RealInnerProductSpace

namespace FPP3

variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} {Q : Measure E} {p q : Ω → E} {F G : Lp ℝ 2 Q}
variable [TopologicalSpace Ω] [OpensMeasurableSpace Ω]
    [TopologicalSpace E] [BorelSpace E] [IsFiniteMeasure Q]
    {μ : ProbabilityMeasure Ω} {μ' : ℕ → ProbabilityMeasure Ω}

theorem continuous_pair_limit (hμ : Tendsto μ' atTop (𝓝 μ))
    (cp : Continuous p) (cq : Continuous q)
    (h₁ : ∀ n, MeasurePreserving p (μ' n : Measure Ω) Q)
    (h₂ : ∀ n, MeasurePreserving q (μ' n : Measure Ω) Q)
    (hp : MeasurePreserving p (μ : Measure Ω) Q) (hq : MeasurePreserving q (μ : Measure Ω) Q)
    (f : E →ᵇ ℝ) :
    Tendsto (fun n => pairMoment (h₁ n) (h₂ n) (BoundedContinuousFunction.toLp 2 Q ℝ f)) atTop
      (𝓝 (pairMoment hp hq (BoundedContinuousFunction.toLp 2 Q ℝ f))) := by
  have he := BoundedContinuousFunction.coeFn_toLp 2 Q ℝ f
  simp_rw [fun n => pairMoment_eq (h₁ n) (h₂ n) he,pairMoment_eq hp hq he]
  exact ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp hμ
    ((f.compContinuous ⟨p,cp⟩) * (f.compContinuous ⟨q,cq⟩))

end FPP3
