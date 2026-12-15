module

public import FPP3.Braids.FailureSublist
public import FPP3.Braids.ChainDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the chain estimates over every possible failure pattern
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


theorem residue_budget {b : ℕ} (hC : 0 ≤ C) (hA : 0 ≤ A) (hP : 0 < P)
    (hb : b ≤ 2^(n/P+1)) :
    (b:ℝ) * (C * Real.exp (-2*(n:ℝ)/P) * A) ≤ C * A * Real.exp (1-(n:ℝ)/P) := by
  have hc : (b:ℝ) ≤ 2^(n/P+1) := by exact_mod_cast hb
  refine (mul_le_mul_of_nonneg_right hc (by positivity)).trans ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (residue_entropy_exp hP n) (mul_nonneg hC hA))
  exact le_of_eq (by ring)

def sortedEvent {Ω ι κ : Type*} (f : ℕ → ι → κ) (H : ℕ → κ → Set Ω)
    (J : ℕ → κ → ℕ → κ → Set Ω) (V : ι → Set Ω) (T : Finset ℕ) (o : ι) :=
  chainEvent f H J V T.sort o

theorem subset_charge (ha : ChainRoot μ F f H S A)
    (h : ChainEdge μ F f J S P ξ) (ht : ChainTerminal μ F f V S C)
    (hξ : 0 ≤ ξ) (hξ' : ξ ≤ Real.exp (-4/α)) (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hP : 0 < P) (hα : 0 < α)
    (hn : 0 < n) (hn' : 2*(P:ℝ) ≤ α*n)
    (hT : T ∈ longSubsets S P k n α) (G : Finset ι) :
      ∑ o ∈ G, μ.real (sortedEvent f H J V T o) ≤
        C * Real.exp (-2*(n:ℝ)/P) * A := by
  obtain ⟨hl,he,hb⟩ := longSubsets_data hT hα hn
  have hh := chain_charge ha h ht hξ hC hl he G
  have hh' := long_chain_exponential hP hα hξ hξ' hn' hb
  exact hh.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hh' hC) hA)

theorem residue_charge (ha : ChainRoot μ F f H S A)
    (h : ChainEdge μ F f J S P ξ) (ht : ChainTerminal μ F f V S C)
    (hξ : 0 ≤ ξ) (hξ' : ξ ≤ Real.exp (-4/α)) (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hP : 0 < P) (hα : 0 < α) (hS : ∀ i ∈ S, i ≤ n)
    (hn : 0 < n) (hn' : 2*(P:ℝ) ≤ α*n)
    (k : ℕ) (G : Finset ι) :
    ∑ o ∈ G, μ.real (residueEvent f H J V S P k n α o) ≤
      C * A * Real.exp (1-(n:ℝ)/P) := by
  refine le_trans ?_ (residue_budget (b:=(longSubsets S P k n α).card) hC hA hP
    (longSubsets_card hS P k α))
  have hc := count_catalog (μ:=μ) (R:=longSubsets S P k n α)
    (W:=sortedEvent f H J V)
    (G:=G) (C:=C * Real.exp (-2*(n:ℝ)/P) * A)
    (fun T hT => subset_charge (k:=k) (T:=T) ha h ht hξ hξ' hC hA hP hα hn hn' hT G)
  simpa only [residueEvent,sortedEvent] using hc

theorem sublist_charge (ha : ChainRoot μ F f H S A)
    (h : ChainEdge μ F f J S P ξ) (ht : ChainTerminal μ F f V S C)
    (hξ : 0 ≤ ξ) (hξ' : ξ ≤ Real.exp (-4/α)) (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hP : 0 < P) (hα : 0 < α) (hS : ∀ i ∈ S, i ≤ n)
    (hn : 0 < n) (hn' : 2*(P:ℝ) ≤ α*n)
    (hdec : (P:ℝ) * Real.exp (1-(n:ℝ)/P) ≤ (dyadicSize n)^((1:ℝ)/(2*P)))
    (G : Finset ι) :
    ∑ o ∈ G, μ.real (sublistEvent f H J V S P n α o) ≤
      C * A * (dyadicSize n)^((1:ℝ)/(2*P)) := by
  have hh := count_catalog (R:=Finset.range P)
    (W:=fun k o => residueEvent f H J V S P k n α o)
    (fun k _ => residue_charge ha h ht hξ hξ' hC hA hP hα hS hn hn' k G)
  rw [Finset.card_range] at hh
  refine hh.trans ?_
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left hdec (mul_nonneg hC hA)

end FPP3
