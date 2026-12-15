module

public import FPP3.Braids.GuideProbability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The full two-tube conclusion for a prescribed step count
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


theorem BoxStrategy.tuning
    (h : BoxStrategy ν r W Q H₁ B₁ p₀ N m)
    (hu : TubeUnits r W Q P₀ R J) (hb : TwoStrengths P₀ H₁ B₁)
    (hω : ∀ p, |ω p| ≤ D) (hs : GuideSchedule a b r k)
    (hg : GuideGeometry Φ a b J r W E) (hd : GuideSeparated Φ a b J δ)
    (he : GuideEnds Φ a b δ η)
    (h₀ : GapScales r J δ M (slotPrice B₁ Q) (K+(D+5*B₁ false*Q)))
    (hW : 5*W ≤ η/2) (hε : 5*B₁ false*Q ≤ ε) (hD : D ≤ B₁ true*Q*k)
    (hK : 0 ≤ K) (hH : H+(D+5*B₁ false*Q) < K)
    (hn : 2*k ≤ N) (hm : R ≤ (2:ℝ)^m)
    (hE : IsClosed E') (ho : ∀ p t, t ∈ Icc a b → E' ⊆ (ball (Φ p t) J)ᶜ) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      BandForcing ν a b E E' r P₀ Q M (fun p => Φ p a) (fun p => Φ p b)
        (targetSaving B₁ Q k) H δ η ε ω p₀ X := by
  have hk := hs.2.2.1
  have hl := hg.layout hs hu
  have hJ : R*W < J := by linarith only [hu.range.1,hu.range.2.2.2.2.1]
  have h₁ (i : ℕ) (hi : i < 2*k) : E' ⊆ (ball (guidePosition Φ a b k i) J)ᶜ :=
    ho (guideColor i) _ (uniformTimes_mem hs.1 hk (by omega : i/2 ≤ k))
  have h₂ : D ≤ targetSaving B₁ Q k := by
    have hh := (abs_nonneg _).trans (hω true)
    unfold targetSaving
    linarith only [hD,hh]
  have h₃ : GuideEnds Φ (uniformTimes a b k 0) (uniformTimes a b k k) δ η := by
    rwa [uniformTimes_zero,uniformTimes_end _ _ hk]
  have h₄ : GuideSeparated Φ (uniformTimes a b k 0) (uniformTimes a b k k) J δ := by
    rwa [uniformTimes_zero,uniformTimes_end _ _ hk]
  filter_upwards [h.guide hl hu hb hk hω hD hn hm hE hJ h₁] with X hx
  have hh := hx.tuned hl hu hb hω h₀ h₃ hW hε h₂ hK hH hk h₄
  rwa [uniformTimes_zero,uniformTimes_end _ _ hk] at hh

end FPP3
