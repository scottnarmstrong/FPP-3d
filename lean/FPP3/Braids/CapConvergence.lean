module

public import FPP3.Braids.CapError
public import FPP3.Braids.FiniteProbability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weak convergence tested against a capped nonnegative function
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ε δ K a b : ℝ} {Y Z : Ω → ℝ}
variable {E : Type*} [TopologicalSpace E] [MeasurableSpace E] [BorelSpace E]
variable {ν : Measure E} [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
variable {X : ℕ → Ω → E} {F G : E → ℝ}

theorem cap_convergence (hν : TendstoInDistribution X atTop id (fun _ => P) ν)
    (hF : Continuous F) (h₀ : ∀ x, 0 ≤ F x) (hε : 0 < ε) :
    Tendsto (fun j => ∫ ω, min (F (X j ω)) (1/ε) ∂P) atTop
      (𝓝 (∫ x, min (F x) (1/ε) ∂ν)) := by
  let T := fun x => min (F x) (1/ε)
  have hc : Continuous T := hF.min continuous_const
  have hb (x) : ‖T x‖ ≤ 1/ε := by
    have hh : 0 ≤ T x := le_min (h₀ x) (by positivity)
    rw [Real.norm_eq_abs,abs_of_nonneg hh]
    exact min_le_right _ _
  let Y := BoundedContinuousFunction.ofNormedAddCommGroup T hc (1/ε) hb
  exact (tendstoInDistribution_iff_forall_integral_rclike_tendsto ℝ
    hν.forall_aemeasurable hν.aemeasurable_limit).mp hν Y

end FPP3
