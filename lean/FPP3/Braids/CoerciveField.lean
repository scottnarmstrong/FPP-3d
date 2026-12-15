module

public import FPP3.Braids.CoerciveSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Almost sure coercivity at every rational step
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem rational_coercive (hp : RationalPressure ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), RationalCoercive X := by
  have hh (i : RationalStep) (n : ℕ) := (jump_series hp i
    (by positivity : 0 < (n : ℝ)+1) zero_lt_one).1
  filter_upwards [ae_all_iff.mpr (fun i => ae_all_iff.mpr (hh i))] with X hX
  intro i B c
  obtain ⟨n,hn⟩ := exists_nat_gt (2*B)
  obtain ⟨K,hK,h⟩ := coercive_slice (by positivity : 0 < (n:ℝ)+1) (hX i n) c
  exact ⟨K,hK,fun x y hx => h x y (by linarith only [hx,hn])⟩

end FPP3
