module

public import FPP3.Braids.NestedChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extracting the event on a deterministic sublist of failed indices
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


variable {ω : Ω} {o : ι}

def ChainWitness {Ω ι κ : Type*} (f : ℕ → ι → κ) (H : ℕ → κ → Set Ω)
    (J : ℕ → κ → ℕ → κ → Set Ω) (V : ι → Set Ω) (P : ℕ)
    (S : Finset ℕ) (o : ι) (ω : Ω) : Prop :=
  ω ∈ V o ∧ (∀ i ∈ S, ω ∈ H i (f i o)) ∧ ∀ i ∈ S, ∀ j ∈ S, i+P ≤ j →
    ω ∈ J i (f i o) j (f j o)

omit [MeasurableSpace Ω] in
theorem ChainWitness.suffix (h : ChainWitness f H J V P S o ω)
    (hL : IndexChain S P (i::L)) : ω ∈ chainSuffix f J V i L o := by
  induction L generalizing i with
  | nil => exact h.1
  | cons j L ih =>
    rw [chainSuffix]
    exact ⟨h.2.2 i hL.head j hL.tail.head hL.step,ih hL.tail⟩

omit [MeasurableSpace Ω] in
theorem ChainWitness.event (h : ChainWitness f H J V P S o ω)
    (hL : IndexChain S P L) : ω ∈ chainEvent f H J V L o := by
  cases L with
  | nil => exact h.1
  | cons i L =>
    rw [chainEvent]
    exact ⟨h.2.1 i hL.head,h.suffix hL⟩

theorem IndexChain.mono (h : IndexChain S P L) (hst : S ⊆ T) :
    IndexChain T P L := ⟨fun i hi => hst (h.1 i hi),h.2⟩

end FPP3
