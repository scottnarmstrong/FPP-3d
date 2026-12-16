module

public import FPP3.Layer.Data
public import FPP3.Slots.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A successful conditional step through a compact set of pairs
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}

abbrev SlotPair := RationalField × RationalField

noncomputable def SlotLayer.κ (L : SlotLayer ν o z H ε ζ Λ δ) :
    Kernel RationalField RationalField :=
  L.R.toMeasure.condKernel

instance slotLayer_markov (L : SlotLayer ν o z H ε ζ Λ δ) : IsMarkovKernel L.κ :=
  inferInstanceAs (IsMarkovKernel L.R.toMeasure.condKernel)

theorem SlotLayer.kernel (L : SlotLayer ν o z H ε ζ Λ δ) :
    (ν : Measure RationalField) ⊗ₘ L.κ = L.R.toMeasure :=
  L.localize.1.kernel

def slotRich (L : SlotLayer ν o z H ε ζ Λ δ) (D : Set SlotPair) : Set RationalField :=
  {x | 1 / 2 ≤ (L.κ x).real {y | (x,y) ∈ D}}

structure SlotStage (L : SlotLayer ν o z H ε ζ Λ δ) (F : Set RationalField) where
  graph : Set SlotPair
  compact : IsCompact graph
  valid : ∀ t ∈ graph, PortalLowering t.1 t.2 o z H ε ζ Λ ∧ t.2 ∈ F

variable {L : SlotLayer ν o z H ε ζ Λ δ} {F : Set RationalField}

def SlotStage.rich (T : SlotStage L F) : Set RationalField :=
  slotRich L T.graph

theorem SlotStage.chance (T : SlotStage L F) (hu : u ∈ T.rich) :
    1 / 2 ≤ (L.κ u).real {v | (u,v) ∈ T.graph} := hu

end FPP3
