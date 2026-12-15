module

public import FPP3.Braids.ChainEntropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Power saving on sites that carry many links to a terminal event
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


def largeChain {Ω ι κ : Type*} (f : ℕ → ι → κ) (H : ℕ → κ → Set Ω)
    (J : ℕ → κ → ℕ → κ → Set Ω) (V : ι → Set Ω)
    (S : Finset ℕ) (P n : ℕ) (α : ℝ) (o : ι) : Set Ω :=
  {ω | ∃ T ⊆ S, α*(n:ℝ) ≤ T.card ∧ ChainWitness f H J V P T o ω}

theorem largeChain_charge [IsFiniteMeasure μ] (ha : ChainRoot μ F f H S A)
    (h : ChainEdge μ F f J S P ξ) (ht : ChainTerminal μ F f V S C)
    (hξ : 0 ≤ ξ) (hξ' : ξ ≤ Real.exp (-4/α)) (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hP : 0 < P) (hα : 0 < α) (hS : ∀ i ∈ S, i ≤ n)
    (hn : 0 < n) (hn' : 2*(P:ℝ) ≤ α*n)
    (hdec : (P:ℝ) * Real.exp (1-(n:ℝ)/P) ≤ (dyadicSize n)^((1:ℝ)/(2*P)))
    (G : Finset ι) :
    ∑ o ∈ G, μ.real (largeChain f H J V S P n α o) ≤
      C * A * (dyadicSize n)^((1:ℝ)/(2*P)) := by
  refine le_trans ?_ (sublist_charge ha h ht hξ hξ' hC hA hP hα hS hn hn' hdec G)
  refine Finset.sum_le_sum fun o _ => measureReal_mono ?_
  rintro ω ⟨T,ht',he,hh⟩
  exact hh.sublist ht' hP he

end FPP3
