module

public import FPP3.Braids.FiniteProbability
public import Mathlib.Probability.Independence.CharacteristicFunction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convergence of characteristic functions along a distributional limit
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]
variable {J : Type*} [Fintype J] {A : Type*} [MeasurableSpace A]
    {ν : Measure A} [IsProbabilityMeasure ν]

theorem characteristic_limit {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E] {Y : ℕ → Ω → E} {X : A → E}
    (h : TendstoInDistribution Y atTop X (fun _ => P) ν)
    (L : StrongDual ℝ E) :
    Tendsto (fun j => charFunDual (P.map (Y j)) L) atTop (𝓝 (charFunDual (ν.map X) L)) :=
  (ProbabilityMeasure.tendsto_iff_forall_integral_rclike_tendsto ℂ).mp h.tendsto
    (BoundedContinuousFunction.probCharDual L)

end FPP3
