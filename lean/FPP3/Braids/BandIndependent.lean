module

public import FPP3.Braids.FiniteBand
public import FPP3.Braids.BandExhaustion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A complete time slab is independent of every outside observation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


theorem band_independent (hi : RationalIndependent ν) (hst : s < t) :
    Indep (bandInfo s t) (restInfo s t) (ν : Measure RationalField) := by
  have hh (n : ℕ) : Indep (finiteWings s t n) (bandInfo s t) (ν : Measure RationalField) :=
    triple_band hi hst.le _ _
  have he := indep_iSup_of_monotone hh (finiteWings_le s t) (bandInfo_le s t)
    (finiteWings_mono s t)
  exact indep_of_indep_of_le_right he.symm (restInfo_wings hst)

end FPP3
