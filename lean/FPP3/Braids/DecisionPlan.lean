module

public import FPP3.Braids.DecisionSupply
public import FPP3.Braids.TrialHistory
public import FPP3.Braids.DecisionDepth
public import FPP3.Braids.DecisionRadius
public import FPP3.Braids.MatchingScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Admissible time rows for conditional trials
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}


def DecisionPlan (ν : ProbabilityMeasure RationalField) (N m Pₐ : ℕ)
    (C Z L L' σ D₄ M H D δ η ε J τ₁ τ₂ p₀ : ℝ) :=
  MatchPlan L σ D₄ M H D δ η ε J τ₁ τ₂ ∧ 0 < N ∧
  visitModulus L 1 * √(1/4/(N:ℝ)) ≤ σ/2 ∧ 0 < p₀ ∧
  DecisionBudget ν C Z L' ∧ DecisionDepth L L' J ε m ∧ DecisionSpacing ν D₄ m Pₐ

def DecisionRoom (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (ℓ d B L D₄ J ε : ℝ) (r : ℚ) :=
  localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100) ∧
  siteRadius n d ≤ J/8*localWidth ν r ∧ 30*B ≤ (ε*localGauge ν r)/2 ∧
  (r:ℝ)^((21:ℝ)/100)*matchExtent L D₄ ≤ 1

def decisionRows (S : Finset ℕ) (r₀ : ℕ → ℚ) (t : ℚ) :=
  S.filter (fun k => 12*r₀ k ≤ t)

theorem CoarseRows.bounded (h : CoarseRows ν n α β K S S') (t : ℚ) :
    decisionRows S S' t ⊆ Finset.range (n+1) := by
  intro k hk
  exact Finset.mem_range.mpr (Nat.lt_succ_of_le (h.2.2 k (Finset.mem_filter.mp hk).1).2.2.2)

theorem DecisionPlan.scale (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hr : CoarseRows ν n α β K S S')
    (hg : ∀ k ∈ S, DecisionRoom ν n ℓ d B L₀ D₄ J ε (S' k))
    (hk : k ∈ decisionRows S S' (meshSiteTime o₀)) :
    DecisionScale ν C Z ℓ (decisionCut (meshSiteTime o₀) k m) (meshSiteTime o₀)
      (meshSitePoint o₀) k (localWidth ν (S' k)) (J*localWidth ν (S' k))
      (ε*localGauge ν (S' k)) B (siteRadius n d) := by
  obtain ⟨hp,_,_,_,hb,ht,_⟩ := h
  obtain ⟨_,_,_,_,hJ,hJ',_,_,hτ,_,hε,he,_⟩ := hp
  obtain ⟨hk',ha⟩ := Finset.mem_filter.mp hk
  obtain ⟨hr',hf,_⟩ := hr.2.2 k hk'
  obtain ⟨hv,hd,hB,_⟩ := hg k hk'
  obtain ⟨hs,_,_,hm,hu⟩ := ht.valid hb.2.2.1 hr' hf (meshSiteTime o₀)
  exact hb.scale hν hℓ hJ hJ' hε (by linarith only [hτ,he]) hr' hf ha
    (hatTime_mem (by positivity) _).2 hv (shellStop_decisionCut _ _ _) (decisionCut_lt _ _ _)
    ((by norm_num : (-2:ℚ) ≤ -1/5).trans hs.1) hm hu hd hB _

end FPP3
