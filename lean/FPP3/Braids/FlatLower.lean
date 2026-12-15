module

public import FPP3.Braids.UnitRandom
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic lower endpoint and a uniform kinetic penalty
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flat_lower_origin (h : IsGLB (Set.range (fun y : BraidSpace => X unitStep (0,y))) c)
    (hc : ∀ z, c ≤ rationalCorrection unitStep X z) :
    rationalOrigin unitStep X = c := by
  let F : BraidSpace → ℝ := fun y => X unitStep (0,y)
  have he : c ≤ F 0 := h.1 ⟨0,rfl⟩
  change F 0 = c
  refine le_antisymm (le_of_not_gt fun hh => ?_) he
  obtain ⟨b,hb,hb'⟩ := exists_between hh
  have hf : Continuous F :=
    (X unitStep).continuous.comp (continuous_const.prodMk continuous_id)
  obtain ⟨r,hr,hf'⟩ := Metric.mem_nhds_iff.mp
    (hf.continuousAt.eventually (lt_mem_nhds hb'))
  have hh' : min b (c + r^2/2) ≤ c := by
    refine h.2 ?_
    rintro _ ⟨y,rfl⟩
    by_cases hy : y ∈ ball (0 : BraidSpace) r
    · exact (min_le_left _ _).trans (hf' hy).le
    · rw [mem_ball,not_lt,dist_comm] at hy
      have hk : c ≤ F y - kinetic (stepSize unitStep) 0 y := hc (0,y)
      rw [unitStep_size,kinetic,mul_one] at hk
      refine (min_le_right _ _).trans ?_
      change _ ≤ F y
      linarith only [hk,pow_le_pow_left₀ hr.le hy 2]
  exact (lt_min hb (by linarith [sq_pos_of_pos hr])).not_ge hh'

end FPP3
