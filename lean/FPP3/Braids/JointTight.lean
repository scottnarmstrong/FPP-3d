module

public import Mathlib.MeasureTheory.Measure.Tight
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint tightness for a countable family of random functions
-/

public section

open MeasureTheory TopologicalSpace Set Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι Ω E : Type*} [Countable ι] [MeasurableSpace Ω] {P : Measure Ω}
    [TopologicalSpace E] [T2Space E] [SecondCountableTopology E]
    [MeasurableSpace E] [BorelSpace E]

theorem countable_joint_tight {X : ℕ → Ω → ι → E}
    (hX : ∀ j, Measurable (X j))
    (h : ∀ i, IsTightMeasureSet (range fun j => P.map (fun ω => X j ω i))) :
    IsTightMeasureSet (range fun j => P.map (X j)) := by
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ε hε
  obtain ⟨α,hα,hα'⟩ := ENNReal.exists_pos_sum_of_countable hε.ne' ι
  have hh (i : ι) := isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mp (h i)
    (α i) (ENNReal.coe_pos.mpr (hα i))
  choose K hK hk using hh
  have hc : IsCompact (Set.pi univ K) := isCompact_univ_pi hK
  refine ⟨_,hc,?_⟩
  rintro _ ⟨j,rfl⟩
  rw [Measure.map_apply (hX j) hc.isClosed.measurableSet.compl]
  let A (i : ι) := {ω | X j ω i ∉ K i}
  have ha (i : ι) : P (A i) ≤ (α i:ℝ≥0∞) := by
    have hu := hk i _ (mem_range_self j)
    have hi : Measurable fun ω => X j ω i := (measurable_pi_apply i).comp (hX j)
    rw [Measure.map_apply hi (hK i).isClosed.measurableSet.compl] at hu
    exact hu
  refine (measure_mono ?_).trans
    ((measure_iUnion_le A).trans ((ENNReal.tsum_le_tsum ha).trans hα'.le))
  intro ω hω
  by_contra he
  apply hω
  exact fun i _ => of_not_not fun h' => he (mem_iUnion.mpr ⟨i,h'⟩)

end FPP3
