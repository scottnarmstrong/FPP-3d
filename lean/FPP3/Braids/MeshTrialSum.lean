module

public import FPP3.Braids.DelayedCancellation
public import FPP3.Braids.MeshTrials
public import FPP3.Braids.TotalMeshMass
public import FPP3.Braids.MeshSignedSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cancellation of the full signed sum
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


theorem MeshTrials.cancel (h : MeshTrials ν n ℓ p₁ e₀ d B P₃ P₄ N Pₐ u v T)
    (ha : DelayStep Pₐ a₀) (hθ : θ ∈ Icc (0:ℝ) 1) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hN : 0 < N) (hn : 1 ≤ n) :
    |siteSum ν (2^n) ℓ p₁ e₀ d B (motionWidth ν (1/5) n) P₃ P₄| ≤
      exp (-(a₀*θ/2*(u*v/(N:ℝ)))*(n:ℝ)) * totalMeshMass ν n ℓ p₁ e₀ d B P₃ P₄ +
      ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ)))*T := by
  obtain ⟨E,hE,hh⟩ := h
  have hc := Finset.sum_le_sum (s:=Finset.univ) fun o _ => (hh o).cancel ha hθ hu hv hN hn
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum] at hc
  rw [← meshSigned_sum]
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    (hc.trans (add_le_add_right (mul_le_mul_of_nonneg_left hE (by positivity)) _))

end FPP3
