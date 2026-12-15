module

public import FPP3.Braids.TraceOrder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Anchors and choices for two staggered changes in each step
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}


def guideColor (j : ℕ) : Bool := decide (j%2 = 0)

def guideTest (Φ : Bool → ℚ → BraidSpace) (J : ℝ) (τ₀ : ℕ → ℚ)
    (Θ : Bool → ℕ → ℝ) (j : ℕ) : Set RationalField :=
  tubeTest (Φ (guideColor j)) J (τ₀ 0) (τ₀ (j/2)) (Θ (guideColor j) (j/2))

def GuideLayout (Φ : Bool → ℚ → BraidSpace) (J : ℝ) (τ₀ a₀ : ℕ → ℚ)
    (z₀ : ℕ → BraidSpace) (k : ℕ) (r : ℚ) (W R : ℝ) (E : Set BraidSpace) : Prop :=
  StrictMono τ₀ ∧ OrderedBoxes a₀ r (2*k) ∧
  (∀ p, TubeInside (Φ p) J (τ₀ 0) (τ₀ k) E) ∧
  ∀ i < 2*k,
    AnchorStep (Φ (guideColor i)) (τ₀ (i/2)) (τ₀ (i/2+1)) r W (a₀ i) (z₀ i) ∧
    MissesTube (Φ (!guideColor i)) J (a₀ i) r (z₀ i) W ∧
    closedBall (z₀ i) (R*W) ⊆ E

def TrackingPlan (Θ : Bool → ℕ → ℝ) (k : ℕ) (Q : ℝ) (B₁ : Bool → ℝ) : Prop :=
  ∀ p, Θ p 0 = 0 ∧ ∀ j < k, TrackingStep Q B₁ (Θ p j) (Θ p (j+1))

theorem guideColor_even (j : ℕ) : guideColor (2*j) = true := by
  simp [guideColor]

theorem guideColor_odd (j : ℕ) : guideColor (2*j+1) = false := by
  simp [guideColor,Nat.add_mod]

theorem GuideLayout.times (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hr : 0 < r)
    (hi : i₀ < 2*k) :
    τ₀ 0 ≤ τ₀ (i₀/2) ∧ τ₀ (i₀/2) < a₀ i₀ ∧ a₀ i₀+r < τ₀ (i₀/2+1) ∧
      τ₀ (i₀/2+1) ≤ τ₀ k := by
  obtain ⟨hl,_,hu,_⟩ := (h.2.2.2 _ hi).1.order hr
  exact ⟨h.1.monotone (Nat.zero_le _),hl,hu,h.1.monotone (by omega)⟩

theorem GuideLayout.selectors (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hr : 0 < r)
    (Θ : Bool → ℕ → ℝ) (i j : ℕ) (hi : i ≤ j) (hj : j < 2*k) :
    ∃ a b, b ≤ a₀ j ∧ MeasurableSet[bandInfo a b] (guideTest Φ J τ₀ Θ i) :=
  ⟨τ₀ 0,τ₀ (i/2),(h.1.monotone (Nat.div_le_div_right hi)).trans (h.times hr hj).2.1.le,
    tubeTest_band _ _ _ _ _⟩

end FPP3
