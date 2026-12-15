module

public import FPP3.Braids.FlatPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Free endpoints attain their minima in a common compact set
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flat_compact_attainment (hX : RationalCoercive X) (i : RationalStep) (B : ℝ) :
    ∃ K : Set BraidSpace, IsCompact K ∧ ∀ x : BraidSpace, ‖x‖ ≤ B →
      ∃ y ∈ K, flatPrice i X x = X i (x,y) ∧ IsLeast (Set.range (fun y : BraidSpace => X i (x,y))) (flatPrice i X x) := by
  have hc : Continuous (fun x => X i (x,0)) :=
    (X i).continuous.comp (continuous_id.prodMk continuous_const)
  obtain ⟨c,hc'⟩ := ((isCompact_closedBall (0:BraidSpace) B).image hc).bddAbove
  obtain ⟨K,hK,h⟩ := hX i B c
  refine ⟨K,hK,fun x hx => ?_⟩
  have h₀ : X i (x,0) ≤ c := hc' ⟨x,by simpa using hx,rfl⟩
  have hz : (0:BraidSpace) ∈ K := h _ _ hx h₀
  obtain ⟨y,hy,hm⟩ := hK.exists_isMinOn ⟨0,hz⟩
    ((X i).continuous.comp (continuous_const.prodMk continuous_id) :
      Continuous (fun y => X i (x,y))).continuousOn
  have hl : IsLeast (Set.range (fun y : BraidSpace => X i (x,y))) (X i (x,y)) := by
    refine ⟨⟨y,rfl⟩,?_⟩
    rintro _ ⟨z,rfl⟩
    by_cases hz' : X i (x,z) ≤ c
    · exact hm (h _ _ hx hz')
    · exact (hm hz).trans (h₀.trans (le_of_not_ge hz'))
  have he : flatPrice i X x = X i (x,y) := hl.isGLB.ciInf_eq
  exact ⟨y,hy,he,he.symm ▸ hl⟩

theorem flat_attained (hX : RationalCoercive X) (i : RationalStep) (x : BraidSpace) :
    IsLeast (Set.range (fun y : BraidSpace => X i (x,y))) (flatPrice i X x) := by
  obtain ⟨_,_,h⟩ := flat_compact_attainment hX i ‖x‖
  obtain ⟨_,_,_,hl⟩ := h x le_rfl
  exact hl

end FPP3
