module

public import FPP3.Braids.SimultaneousTargets
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two uniformly separated guides inside a ball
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
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}
variable {η Δ : ℝ} {x₀ y₀ : Bool → BraidSpace}
variable {k₁ : ℕ} {a₅ b₅ : ℚ} {D₄ : ℝ}
variable {ω' : Bool → ℝ} {ε' η' δ' : ℝ} {f₀ : Bool → ℚ}


def TubeGuides (Φ : Bool → ℚ → BraidSpace) (a b : ℚ) (z : BraidSpace)
    (D J L₀ : ℝ) : Prop :=
  (∀ p t, t ∈ Icc a b → dist (Φ p t) z + J ≤ D) ∧
  (∀ p q, p ≠ q → ∀ t ∈ Icc a b, 2*J ≤ dist (Φ p t) (Φ q t)) ∧
  ∀ p s t, a ≤ s → s ≤ t → t ≤ b → dist (Φ p s) (Φ p t) ≤ L₀*((t:ℝ)-s)

theorem TubeGuides.geometry (h : TubeGuides Φ a b z D J L₀)
    (hL : 0 ≤ L₀) (hW : L₀*(10*(r:ℝ)) ≤ W) :
    GuideGeometry Φ a b J r W (closedBall z D) := by
  refine ⟨?_,h.2.1,?_⟩
  · intro p t ht x hx
    rw [mem_closedBall] at hx ⊢
    linarith only [hx,h.1 p t ht,dist_triangle x (Φ p t) z]
  intro p s t ha hst hb hd
  rw [dist_comm]
  exact (h.2.2 _ _ _ ha hst hb).trans ((mul_le_mul_of_nonneg_left
    (by exact_mod_cast hd) hL).trans hW)

theorem TubeGuides.outside (h : TubeGuides Φ a b z D J L₀) (p : Bool)
    (t : ℚ) (ht : t ∈ Icc a b) : (ball z D)ᶜ ⊆ (ball (Φ p t) J)ᶜ := by
  apply compl_subset_compl.mpr
  intro x hx
  rw [mem_ball] at hx ⊢
  linarith only [hx,h.1 p t ht,dist_triangle x (Φ p t) z]

theorem TubeGuides.separated (h : TubeGuides Φ a b z D J L₀)
    (hL : 0 ≤ L₀) (hδ : L₀*δ ≤ J/40) : GuideSeparated Φ a b J δ :=
  ⟨h.2.1,fun p s t ha hs hb ht => (h.2.2 p s t ha hs hb).trans
    ((mul_le_mul_of_nonneg_left ht hL).trans hδ)⟩

theorem TubeGuides.ends (h : TubeGuides Φ a b z D J L₀)
    (hL : 0 ≤ L₀) (hδ : L₀*δ ≤ η/2) : GuideEnds Φ a b δ η :=
  fun p s t ha hs hb ht => (h.2.2 p s t ha hs hb).trans
    ((mul_le_mul_of_nonneg_left ht hL).trans hδ)

end FPP3
