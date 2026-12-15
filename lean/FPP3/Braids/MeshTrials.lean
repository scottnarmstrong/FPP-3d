module

public import FPP3.Braids.TrialExceptions
public import FPP3.Braids.MeshBill
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Total error across the signed trials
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


def MeshTrials (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ)
    (p e : BraidSpace) (d B : ℝ) (P₁ P₂ : RationalField → RationalTrajectory)
    (N D : ℕ) (u q T : ℝ) :=
  ∃ E : MeshSite ν (1/5) n → ℝ, (∑ o, E o) ≤ T ∧
    ∀ o, TrialSeries (ν : Measure RationalField) (meshSigned ν n ℓ p e d B P₁ P₂ o)
      (meshMass ν n ℓ p e d B P₁ P₂ o) n N D u q (E o)

theorem DecisionPlan.mesh (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hr : CoarseRows ν n α β K S S')
    (hg : ∀ k ∈ S, DecisionRoom ν n ℓ d B L₀ D₄ J ε (S' k))
    (hB : 0 ≤ B) (hd : 0 ≤ d) (hw : Measurable P₃) (hw' : Measurable P₄)
    (hs : DecisionSupply ν N K C Z L₀ σ D₄ M H D δ η ε p₀ n)
    (hb : SmallBill ν n θ)
    (hx : MeshLoss ν n ℓ p₁ e₀ d B P₃ P₄ T
      (SiteInput ν n S S' ℓ p₁ L₀ (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8) d B))
    (hu : ∀ o : MeshSite ν (1/5) n, ∃ U, MeasurableSet U ∧
      (ν : Measure RationalField).real U ≤ (dyadicSize n)^(16:ℝ) ∧
      ∀ X, X ∉ U → MeshWinner ν n ℓ p₁ d B P₃ P₄ o X) :
    MeshTrials ν n ℓ p₁ e₀ d B P₃ P₄ N Pₐ (K/2) ((p₀/2)^2) (T + meshBill n d B θ 1 6) := by
  obtain ⟨A,hA,hE,hh⟩ := hx
  obtain ⟨V,hV,hv,hv'⟩ := hs hr
  refine ⟨fun o => (∫ X in A o, meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o X
    ∂(ν : Measure RationalField)) + 6*massCeiling n d B*(dyadicSize n)^16,?_,?_⟩
  · rw [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
    refine add_le_add hE ?_
    have hp := hb ((dyadicSize n)^16) (pow_nonneg (dyadicSize_pos _).le _) le_rfl
    have hc := massCeiling_nonneg hd hB n
    unfold meshBill
    linarith only [mul_le_mul_of_nonneg_left hp hc]
  exact fun o => h.occupied hν hℓ hr hg hB hd hw hw' (hA o) hV hv hv' (hh o) (hu o)

end FPP3
