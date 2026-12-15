module

public import FPP3.Braids.ChainFiber
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Iterating the conditional count along an ordered list of radii
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


theorem chain_suffix_charge (h : ChainEdge μ F f J S P ξ) (ht : ChainTerminal μ F f V S C)
    (hξ : 0 ≤ ξ) (hC : 0 ≤ C) (hL : IndexChain S P (i::L)) :
    ∀ y (G : Finset ι), (∀ o ∈ G, f i o = y) →
    ∀ E, MeasurableSet[F i y] E →
      ∑ o ∈ G, μ.real (E ∩ chainSuffix f J V i L o) ≤ C * ξ^L.length * μ.real E := by
  induction L generalizing i with
  | nil =>
    simpa only [chainSuffix,List.length_nil,pow_zero,mul_one] using ht i hL.head
  | cons j L ih =>
    intro y G hG E hE
    have hh := chain_step (Z:=chainSuffix f J V j L) h hL.head hL.tail.head
      hL.step hG hE (by positivity) (ih hL.tail)
    simp only [chainSuffix,List.length_cons,pow_succ]
    exact hh.trans_eq (by ring)

theorem chain_charge (ha : ChainRoot μ F f H S A)
    (h : ChainEdge μ F f J S P ξ) (ht : ChainTerminal μ F f V S C)
    (hξ : 0 ≤ ξ) (hC : 0 ≤ C) (hL : IndexChain S P L) (hne : L ≠ [])
    (G : Finset ι) :
    ∑ o ∈ G, μ.real (chainEvent f H J V L o) ≤ C * ξ^(L.length-1) * A := by
  cases L with
  | nil => exact (hne rfl).elim
  | cons i L =>
    simp only [List.length_cons,Nat.add_sub_cancel]
    refine chain_fiber (g:=f i) (w:=fun y => μ.real (H i y)) (by positivity) ?_
      ((ha i hL.head).2 G)
    intro z _
    refine le_trans ?_ (chain_suffix_charge h ht hξ hC hL z
      (G.filter (fun o => f i o = z)) (fun _ ho => (Finset.mem_filter.mp ho).2)
      _ ((ha i hL.head).1 z))
    refine le_of_eq (Finset.sum_congr rfl fun o ho => ?_)
    rw [chainEvent,(Finset.mem_filter.mp ho).2]

end FPP3
