module

public import FPP3.Braids.NoPositiveCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The unit cost cannot be deterministic
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

abbrev unitStep : RationalStep := rationalStep 0 1 zero_lt_one

theorem unitStep_size : stepSize unitStep = 1 := by
  simp [stepSize,stepStart,stepEnd,unitStep,rationalStep]

theorem unit_origin_random (hn : RationalNormalized ν) (ht : RationalStationary ν) (hs : RationalShearInvariant ν) (hp : RationalPressure ν)
    (c : ℝ) :
    ¬ (∀ᵐ X ∂(ν : Measure RationalField), rationalOrigin unitStep X = c) := by
  intro h
  have he : (∫ X, rationalOrigin unitStep X ∂(ν : Measure RationalField)) =
      ∫ _X, c ∂(ν : Measure RationalField) := integral_congr_ae h
  rw [integral_const,probReal_univ,one_smul] at he
  have hc : 0 ≤ c := (hn.2.1 1 zero_lt_one).trans_eq he
  rcases hc.eq_or_lt with he|hl
  · exact rational_origin_not_zero hn (h.mono fun _ hX => hX.trans he.symm)
  · exact no_positive_origin ht hs hp unitStep hl (h.mono fun _ hX => hX.ge)

end FPP3
