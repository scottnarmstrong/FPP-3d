module

public import FPP3.Braids.GuideDuration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Short gaps in one tube and short gaps crossing between tubes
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


def GuideSeparated (Φ : Bool → ℚ → BraidSpace) (a b : ℚ) (J δ : ℝ) : Prop :=
  (∀ p q, p ≠ q → ∀ t ∈ Icc a b, 2*J ≤ dist (Φ p t) (Φ q t)) ∧
  ∀ p s t, a ≤ s → s ≤ t → t ≤ b → (t:ℝ)-s ≤ δ → dist (Φ p s) (Φ p t) ≤ J/40

theorem GuideLayout.touch_point (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hu : TubeUnits r W Q P₀ R J) (hi : i₀ < 2*k) (hs : BoxTouch a₀ z₀ r W i₀ s x) :
    dist x (Φ (guideColor i₀) s) ≤ 5*W ∧ 5*W ≤ J/20 := by
  obtain ⟨hl,_,h₁,h₂⟩ := h.touch_time hu.1 hi hs
  have he := (h.2.2.2 i₀ hi).1.2.2.2 s ⟨h₁,h₂⟩
  obtain ⟨hw,_,_,hr,hj,_⟩ := hu.range
  constructor
  · linarith only [hs.2,he,dist_triangle_right x (Φ (guideColor i₀) s) (z₀ i₀)]
  linarith only [hw,hj,mul_le_mul_of_nonneg_right hr hw.le]

theorem GuideLayout.touch_mem (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hu : TubeUnits r W Q P₀ R J) (hi : i₀ < 2*k) (hs : BoxTouch a₀ z₀ r W i₀ s x) :
    x ∈ E := by
  obtain ⟨hl,hh,_⟩ := h.touch_time hu.1 hi hs
  obtain ⟨hd,hj⟩ := h.touch_point hu hi hs
  exact h.2.2.1 (guideColor i₀) s ⟨hl,hh⟩ (mem_closedBall.mpr
    (by linarith only [hd,hj,hu.range.1]))

theorem GuideSeparated.different (h : GuideSeparated Φ (τ₀ 0) (τ₀ k) J δ)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hi : i₀ < 2*k) (hj : j₀ < 2*k)
    (hs : BoxTouch a₀ z₀ r W i₀ s x) (ht : BoxTouch a₀ z₀ r W j₀ t y)
    (hst : s ≤ t) (hd : (t:ℝ)-s ≤ δ) (he : guideColor i₀ ≠ guideColor j₀) :
    J ≤ dist x y := by
  obtain ⟨ha,hb,_⟩ := hl.touch_time hu.1 hi hs
  obtain ⟨_,hb',_⟩ := hl.touch_time hu.1 hj ht
  obtain ⟨hx,hx'⟩ := hl.touch_point hu hi hs
  obtain ⟨hy,_⟩ := hl.touch_point hu hj ht
  let p := guideColor i₀
  let q := guideColor j₀
  have h₁ := h.1 p q he s ⟨ha,hb⟩
  have h₂ := h.2 q s t ha hst hb' hd
  linarith only [h₁,h₂,hx,hx',hy,hu.range.1,dist_triangle_left (Φ p s) (Φ q s) x,
    dist_triangle x y (Φ q s),dist_triangle y (Φ q t) (Φ q s),dist_comm (Φ q t) (Φ q s)]

end FPP3
