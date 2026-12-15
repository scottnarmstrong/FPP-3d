module

public import FPP3.Braids.ContinuousPairLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weak convergence with fixed marginals determines square-integrable product moments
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

theorem pair_weak_limit [NormalSpace E] [Q.WeaklyRegular]
    (hμ : Tendsto μ' atTop (𝓝 μ))
    (cp : Continuous p) (cq : Continuous q)
    (h₁ : ∀ n, MeasurePreserving p (μ' n : Measure Ω) Q)
    (h₂ : ∀ n, MeasurePreserving q (μ' n : Measure Ω) Q)
    (hp : MeasurePreserving p (μ : Measure Ω) Q) (hq : MeasurePreserving q (μ : Measure Ω) Q)
    {f : E → ℝ} (hf : MemLp f 2 Q) :
    Tendsto (fun n => ∫ ω, f (p ω) * f (q ω) ∂(μ' n : Measure Ω)) atTop
      (𝓝 (∫ ω, f (p ω) * f (q ω) ∂(μ : Measure Ω))) := by
  have hd : DenseRange (BoundedContinuousFunction.toLp 2 Q ℝ :
      (E →ᵇ ℝ) →L[ℝ] Lp ℝ 2 Q) :=
    BoundedContinuousFunction.toLp_denseRange ℝ Q ℝ (by norm_num)
  have hh := dense_pair_limit h₁ h₂ hp hq hd
    (continuous_pair_limit hμ cp cq h₁ h₂ hp hq) (hf.toLp f)
  simpa only [fun n => pairMoment_eq (h₁ n) (h₂ n) hf.coeFn_toLp,
    pairMoment_eq hp hq hf.coeFn_toLp] using hh

end FPP3
