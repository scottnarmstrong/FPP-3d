module

public import Mathlib.MeasureTheory.Function.ConvergenceInDistribution
public import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convergence in probability of a finite vector by coordinates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]

theorem finite_probability_zero {Y : ℕ → Ω → I → ℝ}
    (h : ∀ i, TendstoInMeasure P (fun j ω => Y j ω i) atTop (fun _ => 0)) :
    TendstoInMeasure P Y atTop 0 := by
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  have hh (i : I) := (tendstoInMeasure_iff_measureReal_norm.mp (h i) ε hε)
  have he := tendsto_finsetSum Finset.univ (fun i _ => hh i)
  rw [Finset.sum_const_zero] at he
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds he
    (fun _ => measureReal_nonneg) (fun j => ?_)
  refine (measureReal_mono ?_).trans (measureReal_iUnion_fintype_le _)
  intro ω hω
  simp only [Set.mem_ofPred_eq,mem_iUnion,Pi.zero_apply,sub_zero] at hω ⊢
  by_contra! h'
  exact (not_lt.mpr hω) ((pi_norm_lt_iff hε).mpr h')

end FPP3
