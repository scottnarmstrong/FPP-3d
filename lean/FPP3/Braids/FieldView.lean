module

public import FPP3.Braids.RenewalKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Information up to deterministic equivalence on composing fields
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


@[instance_reducible]
def fieldView (F : MeasurableSpace RationalField) : MeasurableSpace RationalField where
  MeasurableSet' A := ∃ B, MeasurableSet[F] B ∧ ∀ X, RationalComposes X → (X ∈ A ↔ X ∈ B)
  measurableSet_empty := ⟨∅,MeasurableSet.empty,fun _ _ => Iff.rfl⟩
  measurableSet_compl := by
    rintro A ⟨B,hB,he⟩
    exact ⟨Bᶜ,hB.compl,fun X hX => not_congr (he X hX)⟩
  measurableSet_iUnion := by
    intro f h
    choose g hg he using h
    refine ⟨⋃ n, g n,MeasurableSet.iUnion hg,fun X hX => ?_⟩
    rw [mem_iUnion,mem_iUnion]
    exact exists_congr fun n => he n X hX

theorem le_fieldView (F : MeasurableSpace RationalField) : F ≤ fieldView F :=
  fun A hA => ⟨A,hA,fun _ _ => Iff.rfl⟩

theorem fieldView_congr {F : MeasurableSpace RationalField} (h : MeasurableSet[fieldView F] A)
    (he : ∀ X, RationalComposes X → (X ∈ A' ↔ X ∈ A)) :
    MeasurableSet[fieldView F] A' := by
  obtain ⟨B,hB,hh⟩ := h
  exact ⟨B,hB,fun X hX => (he X hX).trans (hh X hX)⟩

end FPP3
