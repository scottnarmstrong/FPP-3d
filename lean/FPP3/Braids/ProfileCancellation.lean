module

public import FPP3.Braids.FrequentCancellation
public import FPP3.Braids.SiteScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fixing the thresholds for the two profile returns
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
variable {a₀ s₀ t₀ b₀ p₂ q₂ θ₀ U₀ Z₀ F₀ : ℝ} {β₀ α₀ γ₀ : ℝ}


theorem ProfilePowers.signed_small (hν : MomentLimit ν) (hp : ProfilePowers ν (1/5) α γ)
    (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀) (hU : 0 < U₀) :
    ∃ᶠ n in atTop, ¬ SiteObstruction ν e₀ s₀ t₀ U₀ (1/5) α γ n := by
  obtain ⟨α₀,K,L₀,hα₀,_,hK,hL,hg⟩ := hp.site_scales hν hα hγ he hs ht
  obtain ⟨ξ,hξ,hh⟩ := rare_mesh hν hK (by norm_num : (0:ℝ) ≤ 16) (by norm_num : (0:ℝ)<1/100)
  obtain ⟨σ,hσ,_,N,hN,hf,D₄,M,hD₄,hM,hu⟩ := uniform_eligibility L₀ hξ
  have he' : 1 ≤ visitBound L₀ 1+1 := by linarith only [visitBound_one L₀ le_rfl]
  obtain ⟨τ₁,hτ₁,hg'⟩ := hg _ he' (σ/2) (by positivity)
  obtain ⟨J,hJ,hJ',hO⟩ := offer_radius hL hτ₁.1
  obtain ⟨τ₂,hτ₂,hr⟩ := hg' (J/8) (by positivity)
  obtain ⟨H,D,δ,η,ε,hD,hδ,hη,hε,hm⟩ := match_plan hL hσ hD₄ hM
    hτ₁.1 hτ₁.2 hτ₂.1 hJ hJ' hO
  obtain ⟨p₀,hp₀,hu'⟩ := hu H D δ η ε hD hδ hη hε
  obtain ⟨C,Z,L₁,hb,hx⟩ := hu'.supply hν hp₀ hK hξ hh
  obtain ⟨m,hd⟩ := decision_depth L₀ L₁ hJ hε
  obtain ⟨Pₐ,_,hw⟩ := decision_spacing hν hD₄ m
  have h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀ :=
    ⟨hm,hN,hf,hp₀,hb,hd,hw⟩
  exact h.frequent hν hp hα hγ he hs ht hU hK hα₀ hr hx

end FPP3
