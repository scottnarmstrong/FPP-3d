module

public import FPP3.Braids.FineMarkCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Root events, edge events and terminal events along a nested sequence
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


def chainSuffix {ι κ Ω : Type*} (f : ℕ → ι → κ) (J : ℕ → κ → ℕ → κ → Set Ω)
    (V : ι → Set Ω) : ℕ → List ℕ → ι → Set Ω
  | _, [], o => V o
  | i, j::L, o => J i (f i o) j (f j o) ∩ chainSuffix f J V j L o

def chainEvent {ι κ Ω : Type*} (f : ℕ → ι → κ) (H : ℕ → κ → Set Ω)
    (J : ℕ → κ → ℕ → κ → Set Ω) (V : ι → Set Ω) :
    List ℕ → ι → Set Ω
  | [], o => V o
  | i::L, o => H i (f i o) ∩ chainSuffix f J V i L o

def ChainRoot (μ : Measure Ω) (F : ℕ → κ → MeasurableSpace Ω)
    (f : ℕ → ι → κ) (H : ℕ → κ → Set Ω) (S : Finset ℕ) (A : ℝ) : Prop :=
  ∀ i ∈ S, (∀ y, MeasurableSet[F i y] (H i y)) ∧
    ∀ G : Finset ι, ∑ y ∈ G.image (f i), μ.real (H i y) ≤ A

def ChainEdge (μ : Measure Ω) (F : ℕ → κ → MeasurableSpace Ω)
    (f : ℕ → ι → κ) (J : ℕ → κ → ℕ → κ → Set Ω)
    (S : Finset ℕ) (P : ℕ) (ξ : ℝ) : Prop :=
  ∀ i ∈ S, ∀ j ∈ S, i+P ≤ j →
    (∀ o, F i (f i o) ≤ F j (f j o) ∧ MeasurableSet[F j (f j o)] (J i (f i o) j (f j o))) ∧
    ∀ (y : κ) (G : Finset ι), (∀ o ∈ G, f i o = y) →
    ∀ E, MeasurableSet[F i y] E →
      ∑ z ∈ G.image (f j), μ.real (E ∩ J i y j z) ≤ ξ * μ.real E

def ChainTerminal (μ : Measure Ω) (F : ℕ → κ → MeasurableSpace Ω)
    (f : ℕ → ι → κ) (V : ι → Set Ω) (S : Finset ℕ) (C : ℝ) : Prop :=
  ∀ i ∈ S, ∀ (y : κ) (G : Finset ι), (∀ o ∈ G, f i o = y) →
    ∀ E, MeasurableSet[F i y] E →
      ∑ o ∈ G, μ.real (E ∩ V o) ≤ C * μ.real E

def IndexChain (S : Finset ℕ) (P : ℕ) (L : List ℕ) : Prop :=
  (∀ i ∈ L, i ∈ S) ∧ L.Pairwise (fun i j => i+P ≤ j)

theorem IndexChain.head (h : IndexChain S P (i::L)) : i ∈ S :=
  h.1 i (List.mem_cons_self ..)

theorem IndexChain.tail (h : IndexChain S P (i::L)) : IndexChain S P L :=
  ⟨fun _ hi => h.1 _ (List.mem_cons_of_mem _ hi),(List.pairwise_cons.mp h.2).2⟩

theorem IndexChain.step (h : IndexChain S P (i::j::L)) : i+P ≤ j :=
  (List.pairwise_cons.mp h.2).1 j (List.mem_cons_self ..)

end FPP3
