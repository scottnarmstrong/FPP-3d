module

public import FPP3.Braids.FlatAttainment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact restriction does not change the free-endpoint cost on bounded sets
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flat_compact_restriction (hX : RationalCoercive X) (i : RationalStep) (B : ℝ) :
    ∃ K : Set BraidSpace, IsCompact K ∧ ∀ x : BraidSpace, ‖x‖ ≤ B →
      flatPrice i X x = sInf ((fun y => X i (x,y)) '' K) := by
  obtain ⟨K,hK,h⟩ := flat_compact_attainment hX i B
  refine ⟨K,hK,fun x hx => ?_⟩
  obtain ⟨y,hy,he,hl⟩ := h x hx
  have hh : IsLeast ((fun y => X i (x,y)) '' K) (flatPrice i X x) := by
    refine ⟨⟨y,hy,he.symm⟩,?_⟩
    rintro _ ⟨z,_,rfl⟩
    exact hl.2 ⟨z,rfl⟩
  exact hh.csInf_eq.symm

end FPP3
