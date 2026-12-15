module

public import FPP3.Braids.DecisionMatches
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive density of rows with an available conditional match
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


def DenseTrials {Ω : Type*} (I : Finset ℕ) (n : ℕ) (u q : ℝ)
    (Q : ℕ → Fin N → Ω → ℝ) (x : Ω) :=
  ∃ J ⊆ I, u*(n:ℝ) ≤ J.card ∧ ∀ j ∈ J, ∃ i : Fin N, q ≤ Q j i x

theorem DecisionPlan.dense (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hr : CoarseRows ν n α β K S S')
    (hg : ∀ k ∈ S, DecisionRoom ν n ℓ d B L₀ D₄ J ε (S' k))
    (hB : 0 ≤ B) (o₀ : MeshSite ν (1/5) n) (p₁ : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField), DecisionMesh ν n S S' N C Z L₀ σ D₄ M H D δ η ε p₀ X →
      SiteInput ν n S S' ℓ p₁ L₀ (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8) d B o₀ X →
      DenseTrials (decisionRows S S' (meshSiteTime o₀)) n (K/2) ((p₀/2)^2)
        (copyWeight (N:=N) ν C Z ℓ p₁ (meshSiteTime o₀) (meshSitePoint o₀) D₄ J ε m S') X := by
  have hh (k : ℕ) := ae_all_iff.mpr fun hk : k ∈ decisionRows S S' (meshSiteTime o₀) =>
    h.copy hν hℓ hr hg hk p₁
  filter_upwards [ae_all_iff.mpr hh] with X hx hX hu
  obtain ⟨I,hI,hi,ht⟩ := (hu.eligible hX.1).inter
    ((hX.2.1 o₀).inter (hX.2.2 o₀))
  have hm (k : ℕ) (hk : k ∈ I) := h.matches hν hℓ hr hg (hI hk) hB hu
    (ht k hk).1.1 (ht k hk).1.2
  refine ⟨I,fun _ hk => (hm _ hk).1,?_,?_⟩
  · linarith only [hi,hr.1,Nat.cast_nonneg (α:=ℝ) S.card]
  exact fun k hk => hx k (hm k hk).1 (ht k hk).2.1 (ht k hk).2.2 (hm k hk).2

end FPP3
