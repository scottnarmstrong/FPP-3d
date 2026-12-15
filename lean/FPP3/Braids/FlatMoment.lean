module

public import FPP3.Braids.FlatReward
public import FPP3.Braids.UnitVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential integrability of the unit flat value
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

noncomputable def unitFlat (x : BraidSpace) (X : RationalField) : ℝ :=
  flatPrice unitStep X x

theorem unitFlat_measurable (x : BraidSpace) : Measurable (unitFlat x) :=
  flatPrice_measurable_at _ _

theorem flat_unit_exp (hn : RationalNormalized ν) (hp : RationalPressure ν) :
    Integrable (fun X => exp |unitFlat 0 X|) (ν : Measure RationalField) := by
  have hi := flat_reward_integrable hp unitStep 0 zero_lt_one
  refine (hn.2.2.1.add hi).mono'
    ((continuous_abs.measurable.comp (unitFlat_measurable 0)).exp.aestronglyMeasurable) ?_
  filter_upwards [rational_coercive hp] with X hX
  rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
  change _ ≤ exp |rationalOrigin unitStep X| + exp (-(1:ℝ) * unitFlat 0 X)
  rw [neg_one_mul]
  rcases le_total 0 (unitFlat 0 X) with h|h
  · rw [abs_of_nonneg h]
    have he : unitFlat 0 X ≤ rationalOrigin unitStep X := (flat_attained hX unitStep 0).2 ⟨0,rfl⟩
    exact (exp_le_exp.mpr (he.trans (le_abs_self _))).trans (le_add_of_nonneg_right (exp_pos _).le)
  · rw [abs_of_nonpos h]
    exact le_add_of_nonneg_left (exp_pos _).le

theorem memLp_two_of_absolute_exp {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {Y : Ω → ℝ} (hm : Measurable Y) (hi : Integrable (fun ω => exp |Y ω|) P) :
    MemLp Y 2 P := by
  apply (memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr
  refine (hi.const_mul 2).mono' (hm.pow_const 2).aestronglyMeasurable
    (ae_of_all _ fun ω => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
  have he := Real.pow_div_factorial_le_exp _ (abs_nonneg (Y ω)) 2
  rw [sq_abs] at he
  norm_num [Nat.factorial] at he
  change _ ≤ 2 * exp |Y ω|
  linarith only [he]

end FPP3
