module

public import FPP3.Braids.UnitRandom
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nondegeneracy of the normalized one-step cost
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem unit_origin_memLp (hn : RationalNormalized ν) :
    MemLp (rationalOrigin unitStep) 2 (ν : Measure RationalField) := by
  have hm := (rationalOrigin_continuous unitStep).measurable
  apply (memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr
  refine (hn.2.2.1.const_mul 2).mono' (hm.pow_const 2).aestronglyMeasurable
    (ae_of_all _ fun X => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
  have he := Real.pow_div_factorial_le_exp _ (abs_nonneg (rationalOrigin unitStep X)) 2
  rw [sq_abs] at he
  norm_num [Nat.factorial] at he
  change _ ≤ 2 * exp |rationalOrigin unitStep X|
  linarith only [he]

theorem unit_variance_pos (hn : RationalNormalized ν) (ht : RationalStationary ν) (hs : RationalShearInvariant ν) (hp : RationalPressure ν) :
    0 < variance (rationalOrigin unitStep) (ν : Measure RationalField) := by
  refine lt_of_le_of_ne (variance_nonneg _ _) fun he => ?_
  exact unit_origin_random hn ht hs hp _
    (ae_eq_integral_of_variance_eq_zero (unit_origin_memLp hn) he.symm)

end FPP3
