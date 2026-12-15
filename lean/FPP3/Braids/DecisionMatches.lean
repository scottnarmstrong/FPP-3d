module

public import FPP3.Braids.DecisionPlan
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive conditional probability of preserving the two arriving profiles
-/

public section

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


theorem DecisionPlan.copy (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hr : CoarseRows ν n α β K S S')
    (hg : ∀ k ∈ S, DecisionRoom ν n ℓ d B L₀ D₄ J ε (S' k))
    (hk : k ∈ decisionRows S S' (meshSiteTime o₀)) (p₁ : BraidSpace) :
    let t := meshSiteTime o₀
    let z := meshSitePoint o₀
    ∀ᵐ X ∂(ν : Measure RationalField), X ∈ decisionInput ν C Z t z k →
      RenewalAvailable ν C Z D₄ p₀ N t z S' k X →
      MatchingScale ν X ℓ p₁ z (S' k) t (decisionCut t k m) k N D₄ J ε p₀ →
      ∃ i : Fin N, (p₀/2)^2 ≤ copyWeight ν C Z ℓ p₁ t z D₄ J ε m S' k i X := by
  obtain ⟨hr',hf,_⟩ := hr.2.2 k (Finset.mem_filter.mp hk).1
  have hc := h.scale hν hℓ hr hg hk
  have hh (i : Fin N) := hc.lower hν p₁ (incoming_in_shell hr' hf _ i)
    (D₄*localWidth ν (S' k)) h.2.2.2.1.le
  filter_upwards [ae_all_iff.mpr hh] with X hx hX he hm
  obtain ⟨i,hi⟩ := hm
  exact ⟨i,hx i hX (he i) hi⟩

theorem DecisionPlan.matches (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hr : CoarseRows ν n α β K S S')
    (hg : ∀ k ∈ S, DecisionRoom ν n ℓ d B L₀ D₄ J ε (S' k))
    (hk : k ∈ S) (hB : 0 ≤ B)
    (hx : SiteInput ν n S S' ℓ p₁ L₀ (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8) d B o₀ X)
    (hs : StableScale ν X ℓ p₁ (S' k) (meshSiteTime o₀) (meshSitePoint o₀) L₀
      (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8))
    (he : EligibleScale ν X (S' k) (meshSiteTime o₀) (meshSitePoint o₀) k N
      L₀ σ D₄ M H D δ η ε p₀) :
    k ∈ decisionRows S S' (meshSiteTime o₀) ∧
    MatchingScale ν X ℓ p₁ (meshSitePoint o₀) (S' k) (meshSiteTime o₀)
      (decisionCut (meshSiteTime o₀) k m) k N D₄ J ε p₀ := by
  obtain ⟨hp,hN,hf,_,hb,ht,_⟩ := h
  obtain ⟨hr',hw,_⟩ := hr.2.2 k hk
  obtain ⟨Γ,hΓ⟩ := hx.2.1.witness
  obtain ⟨_,hd,hK,hv⟩ := hg k hk
  obtain ⟨hu,hu',hm,_⟩ := ht.valid hb.2.2.1 hr' hw (meshSiteTime o₀)
  have he' : 2*d ≤ siteRadius n d := le_add_of_nonneg_left
    (mul_nonneg (by norm_num) (Real.rpow_nonneg (dyadicSize_pos _).le _))
  refine ⟨Finset.mem_filter.mpr ⟨hk,?_⟩,he.match hx.1 hν hℓ hN hf hp hs hΓ
    (he'.trans hd) (by linarith only [hB,hK]) hv hu hu' hm⟩
  obtain ⟨_,_,hh,_⟩ := hs.1
  exact hh

end FPP3
