module

public import FPP3.Braids.SeriesMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The random series of all jump rewards is integrable
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem jump_series (hp : RationalPressure ν) (i : RationalStep)
    (hr : 0 < r) (hR : 0 < R) :
    (∀ᵐ X ∂(ν : Measure RationalField), Summable (fun k => jumpReward i r R k X)) ∧
      Integrable (fun X => ∑' k, jumpReward i r R k X) (ν : Measure RationalField) := by
  obtain ⟨hi,hs,_⟩ := hp i r R hr hR
  exact series_moment (fun _ _ => (jumpReward_pos _ _ _ _ _).le) hi hs

end FPP3
