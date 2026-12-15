module

public import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
public import Mathlib.Dynamics.Ergodic.MeasurePreserving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Perturbation after varying measure-preserving changes of environment
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

theorem probability_perturbation {X Y : ℕ → Ω → ℝ} {D : ℕ → ℝ} {g : ℕ → Ω → Ω}
    (hX : TendstoInMeasure P X atTop (fun _ => 0))
    (hD : Tendsto D atTop (𝓝 0)) (hg : ∀ j, MeasurePreserving (g j) P P)
    (hy : ∀ j ω, Y j ω = D j - X j (g j ω)) :
    TendstoInMeasure P Y atTop (fun _ => 0) := by
  rw [tendstoInMeasure_iff_norm] at hX ⊢
  intro ε hε
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (hX _ (half_pos hε)) (Eventually.of_forall fun _ => bot_le) ?_
  filter_upwards [Metric.tendsto_nhds.mp hD _ (half_pos hε)] with j hj
  refine (measure_mono ?_).trans ((hg j).measure_preimage_le _)
  intro ω hω
  simp only [Set.mem_ofPred_eq,mem_preimage,sub_zero] at hω ⊢
  rw [hy] at hω
  rw [dist_zero_right] at hj
  by_contra! h
  exact (not_lt.mpr hω) ((norm_sub_le _ _).trans_lt
    ((add_lt_add hj h).trans_eq (add_halves ε)))

end FPP3
