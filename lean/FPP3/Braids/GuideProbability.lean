module

public import FPP3.Braids.GuideGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The conditional probability of an adjusted band under an ordinary price test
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


def BandForcing (ν : ProbabilityMeasure RationalField) (a b : ℚ) (E E' : Set BraidSpace)
    (r : ℚ) (P Q M : ℝ) (x₀ y₀ : Bool → BraidSpace) (S₀ H δ η ε : ℝ)
    (ω : Bool → ℝ) (p₀ : ℝ) (X : RationalField) : Prop :=
  let μ := renewal (ν : Measure RationalField) (exteriorInfo_le a b E') X
  ∀ C G, μ.real C ≤ 1/10 →
    (∀ Y, Y ∉ C → BandPrice Y a b E r P Q ∧ BandUniform Y a b E M) →
    (∀ Y Z, Y ∉ C → TypicalField Y →
      SameTimeExterior a b X Y → SameSpatialActions E' X Y →
      TunedBand Y Z E a b x₀ y₀ S₀ H δ η ε ω → Z ∈ G) →
    p₀ ≤ μ.real G

theorem GuideForcing.tuned
    (h : GuideForcing ν E' Φ J τ₀ a₀ z₀ k r W Q R P₀ E B₁ ω p₀ X)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (hω : ∀ p, |ω p| ≤ D)
    (h₀ : GapScales r J δ M (slotPrice B₁ Q) (K+(D+5*B₁ false*Q)))
    (he : GuideEnds Φ (τ₀ 0) (τ₀ k) δ η)
    (hW : 5*W ≤ η/2) (hε : 5*B₁ false*Q ≤ ε) (hD : D ≤ targetSaving B₁ Q k)
    (hK : 0 ≤ K) (hH : H+(D+5*B₁ false*Q) < K)
    (hk : 0 < k) (hs : GuideSeparated Φ (τ₀ 0) (τ₀ k) J δ) :
    BandForcing ν (τ₀ 0) (τ₀ k) E E' r P₀ Q M
      (fun p => Φ p (τ₀ 0)) (fun p => Φ p (τ₀ k)) (targetSaving B₁ Q k) H δ η ε ω p₀ X := by
  intro C G hC hF hG
  refine h C G hC ?_
  intro Y Z hy ht he' hf hZ
  obtain ⟨hc,hm⟩ := hF Y hy
  exact hG _ _ hy ht he' hf
    ((hZ hc).tuned hl hu hb ht.1 hω hc h₀ he hW hε hD hK hH hk hm hs)

end FPP3
