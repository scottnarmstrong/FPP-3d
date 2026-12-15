module

public import FPP3.Braids.GuideSlot
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Remembering the last run and the price of reaching it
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


def PaidRun (Y : RationalField) (Φ : Bool → ℚ → BraidSpace) (J : ℝ)
    (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (r : ℚ) (W A₀ K : ℝ)
    (i j : ℕ) (s t : ℚ) (x y : BraidSpace) (C : ℝ) : Prop :=
  BoxTouch a₀ z₀ r W i s x ∧ BoxTouch a₀ z₀ r W j t y ∧
  ∃ l d z C₁ C₂, i ≤ l ∧ l ≤ j ∧ s ≤ d ∧ d ≤ t ∧
    BoxTouch a₀ z₀ r W l d z ∧ guideColor l = guideColor j ∧
    TubeTravel Y (Φ (guideColor l)) J d t z y C₂ ∧ C₁+C₂ ≤ C ∧
    ((l = i ∧ d = s ∧ z = x ∧ C₁ = 0) ∨
      -(A₀)*(guideSlot l-guideSlot i)+K ≤ C₁)

def RunBound (Y : RationalField) (Φ : Bool → ℚ → BraidSpace) (J : ℝ)
    (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (r : ℚ) (W : ℝ)
    (k : ℕ) (A₀ D : ℝ) : Prop :=
  ∀ i j, i ≤ j → j < 2*k → guideColor i = guideColor j →
  ∀ s t, s ≤ t → ∀ x y, BoxTouch a₀ z₀ r W i s x → BoxTouch a₀ z₀ r W j t y →
    ∀ C, TubeTravel Y (Φ (guideColor i)) J s t x y C →
    -A₀*(guideSlot j+1-guideSlot i)-D ≤ C

theorem PaidRun.single (hs : BoxTouch a₀ z₀ r W i₀ s x)
    (ht : BoxTouch a₀ z₀ r W i₀ t y) (hst : s ≤ t)
    (hw : TubeTravel Y (Φ (guideColor i₀)) J s t x y C) :
    PaidRun Y Φ J a₀ z₀ r W A₀ K i₀ i₀ s t x y C :=
  ⟨hs,ht,i₀,s,x,0,C,le_rfl,le_rfl,le_rfl,hst,hs,rfl,hw,(zero_add _).le,
    Or.inl ⟨rfl,rfl,rfl,rfl⟩⟩

theorem PaidRun.lower (h : PaidRun Y Φ J a₀ z₀ r W A₀ K i₀ j₀ s t x y C)
    (hb : RunBound Y Φ J a₀ z₀ r W k A₀ D) (hj : j₀ < 2*k) (hK : 0 ≤ K) :
    -A₀*(guideSlot j₀+1-guideSlot i₀)-D ≤ C := by
  obtain ⟨_,ht,l,d,z,C₁,C₂,hi,hl,_,hd,hz,he,hv,hc,hp⟩ := h
  have hh := hb l j₀ hl hj he d t hd z y hz ht C₂ hv
  rcases hp with ⟨rfl,_,_,rfl⟩|hp
  · linarith only [hh,hc]
  linarith only [hh,hc,hp,hK]

theorem PaidRun.clean (h : PaidRun Y Φ J a₀ z₀ r W A₀ K i₀ j₀ s t x y C)
    (hb : RunBound Y Φ J a₀ z₀ r W k A₀ D) (hj : j₀ < 2*k)
    (hA : 0 ≤ A₀) (hc : C < -A₀*k-D+K) :
    guideColor i₀ = guideColor j₀ ∧ TubeTravel Y (Φ (guideColor i₀)) J s t x y C := by
  obtain ⟨_,ht,l,d,z,C₁,C₂,hi,hl,_,hd,hz,he,hv,hh,hp⟩ := h
  rcases hp with ⟨rfl,rfl,rfl,rfl⟩|hp
  · rw [zero_add] at hh
    exact ⟨he,hv.raise hh⟩
  have hu := hb l j₀ hl hj he d t hd z y hz ht C₂ hv
  have ht' := mul_le_mul_of_nonneg_left (guideSlot_range (hi.trans hl) hj).2 hA
  linarith only [hu,hp,hh,ht',hc]

end FPP3
