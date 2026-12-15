module

public import FPP3.Braids.CharacteristicLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing finite independence to joint distributional limits
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]
variable {J : Type*} [Fintype J] {A : Type*} [MeasurableSpace A]
    {ν : Measure A} [IsProbabilityMeasure ν]

theorem independent_limit {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [SecondCountableTopology E] [MeasurableSpace E] [BorelSpace E]
    {Y : ℕ → Ω → I → E} {X : A → I → E}
    (h : TendstoInDistribution Y atTop X (fun _ => P) ν)
    (hi : ∀ j, iIndepFun (fun i ω => Y j ω i) P) :
    iIndepFun (fun i x => X x i) ν := by
  classical
  have hc (i : I) := h.continuous_comp (continuous_apply i)
  have hm (i : I) : AEMeasurable (fun x => X x i) ν := (hc i).aemeasurable_limit
  have hm' (j : ℕ) (i : I) : AEMeasurable (fun ω => Y j ω i) P :=
    (hc i).forall_aemeasurable j
  rw [iIndepFun_iff_charFunDual_pi hm]
  intro L
  have he := tendsto_finsetProd Finset.univ (fun i _ =>
    characteristic_limit (hc i) (L.comp (.single ℝ (fun _ => E) i)))
  exact tendsto_nhds_unique (characteristic_limit h L)
    (he.congr (fun j => (((iIndepFun_iff_charFunDual_pi (hm' j)).mp (hi j)) L).symm))

end FPP3
