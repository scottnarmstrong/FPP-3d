module

public import FPP3.Braids.BoxOutcome
public import FPP3.Braids.UniformStrengths
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform conditional forcing for arbitrary predictable schedules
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
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}


def BoxStrategy (ν : ProbabilityMeasure RationalField) (r : ℚ) (W Q : ℝ)
    (H₁ B₁ : Bool → ℝ) (p₀ : ℝ) (N m : ℕ) : Prop :=
  ∀ n ≤ N, ∀ R ≤ (2:ℝ)^m, 2 ≤ R → ∀ D, R*W < D →
  ∀ (u v : ℝ) (E : Set BraidSpace), IsClosed E →
  ∀ (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (U₀ : ℕ → Set RationalField),
    (∀ i < n, u ≤ (a₀ i:ℝ) ∧ (a₀ i:ℝ)+(r:ℝ) ≤ v ∧ E ⊆ (ball (z₀ i) D)ᶜ) →
    (∀ i j, i < j → j < n → a₀ i+r ≤ a₀ j ∨ W+D ≤ dist (z₀ i) (z₀ j)) →
    (∀ i j, i ≤ j → j < n → ∃ a b, b ≤ a₀ j ∧ MeasurableSet[bandInfo a b] (U₀ i)) →
    ∀ᵐ X ∂(ν : Measure RationalField),
      OffersForce ν u v E (fun Y Z => ∃ F, F 0 = Y ∧ F n = Z ∧
        BoxTrace r W Q R H₁ B₁ n a₀ z₀ U₀ F) p₀ X

theorem box_strategy (hν : MomentLimit ν) (hr : 0 < r)
    (hW : 0 < W) (hQ : 0 < Q) (he : W^2 = (r:ℝ)*Q)
    (hp : 0 < p₀) (h₁ : p₀ ≤ 1) (hq : 0 ≤ q₀) (hn : N*q₀ ≤ 1/10)
    (h : ∀ R ≤ (2:ℝ)^m, BoxLaws ν hr W Q R H₁ B₁ p₀ q₀) :
    BoxStrategy ν r W Q H₁ B₁ (loweringMass p₀ N) N m := by
  intro n hn' R hR h₂ D hD u v E hE a z U ho hd hu
  have hc : (n:ℝ)*q₀ ≤ 1/10 :=
    (mul_le_mul_of_nonneg_right (by exact_mod_cast hn' : (n:ℝ) ≤ N) hq).trans hn
  have hl : loweringMass p₀ N ≤ loweringMass p₀ n := by
    unfold loweringMass
    exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one
      (by positivity) (by linarith only [h₁]) hn') (by norm_num)
  filter_upwards [(h R hR).force hν hp hc hW hQ h₂ hD hE ho hd hu] with X hx
  intro C G hC hG
  exact hl.trans (hx C G hC (fun Y Z hy ht he' hs hZ =>
    hG Y Z hy ht he' hs (boxPath_trace hW hQ he hZ)))

end FPP3
