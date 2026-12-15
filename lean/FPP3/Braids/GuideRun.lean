module

public import FPP3.Braids.GuideTracking
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging a run of visits between two anchors by the running targets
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


def BoxTouch (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (r : ℚ) (W : ℝ)
    (i : ℕ) (s : ℚ) (x : BraidSpace) : Prop :=
  s ∈ Icc (a₀ i) (a₀ i+r) ∧ dist x (z₀ i) ≤ 4*W

theorem GuidePrices.run (h : GuidePrices Y Φ J τ₀ k Q B₁ Θ)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁)
    (hx : RegularField X) (hc : BandPrice X (τ₀ 0) (τ₀ k) E r P₀ Q)
    (hy : RationalComposes Y) (hle : FieldLe Y X)
    (hi : i₀ < 2*k) (hj : j₀ < 2*k) (he : guideColor i₀ = guideColor j₀)
    (hs : BoxTouch a₀ z₀ r W i₀ s x) (ht : BoxTouch a₀ z₀ r W j₀ t y)
    (hst : s ≤ t) (hw : TubeTravel Y (Φ (guideColor i₀)) J s t x y C) :
    Θ (guideColor i₀) (j₀/2+1) - Θ (guideColor i₀) (i₀/2) - 5*B₁ false*Q ≤ C := by
  obtain ⟨hl₀,h₁,_,_⟩ := hl.times hu.1 hi
  obtain ⟨_,_,h₂,_⟩ := hl.times hu.1 hj
  have ha := ((hl.available hu hx hc hi).lower hle _ hs.1 _ hs.2).1
  have hd := ((hl.available hu hx hc hj).lower hle _ ht.1 _ ht.2).2
  rw [← he] at hd
  have h₃ := h₁.le.trans hs.1.1
  have h₄ := ht.1.2.trans h₂.le
  have h₅ := hl₀.trans h₃
  have h₆ := h₅.trans hst
  have hv := (h (guideColor i₀) (i₀/2) (by omega)).1
  have hh := ((hv.join ha hy hl₀ h₃ le_rfl).join hw hy h₅ hst le_rfl).join hd hy h₆ h₄ le_rfl
  have hp := (h (guideColor i₀) (j₀/2+1) (by omega)).2 _ hh
  obtain ⟨hP,h₇,h₈,h₉,_⟩ := hb.bounds false
  have hv' : 48*P₀ ≤ B₁ false := by linarith only [hP,h₇,h₈,h₉]
  linarith only [hp,mul_le_mul_of_nonneg_right hv' hu.range.2.1.le]

end FPP3
