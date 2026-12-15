module

public import FPP3.Braids.SegmentAccuracy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The chosen entrance and the old family at the exit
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}


theorem AccurateSegment.gap
    (h : AccurateSegment X ℓ a b w (Γ j' a) (Γ (π₀ j') b) t D₁ D₃ ε)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hb : b ∈ Icc (0:ℚ) 1)
    (hd : -S₀+pairingOffset X ℓ p₁ a b Γ π₀ j'-ε ≤ D₂)
    (hp : D₁+D₂+D₃+initialPrice ℓ (familyCenter p₁ i') w ≤
      freeMinimum X ℓ (familyCenter p₁ i')-S₀+V) :
    arrivalGap X ℓ (familyCenter p₁ i') a (Γ j' a) -
      arrivalGap X ℓ (familyCenter p₁ j') a (Γ j' a) ≤ V+5*ε := by
  have he := arrivalGap_lower hx hℓ hb (familyCenter p₁ (π₀ j')) (Γ (π₀ j') b)
  rw [pairingOffset] at hd
  rw [arrivalGap,arrivalGap]
  unfold arrivalGap at he hd
  linarith only [h.1 (familyCenter p₁ i'),h.2.1,he,hd,hp]

theorem AccurateSegment.correct
    (h : AccurateSegment X ℓ a b w (Γ j' a) (Γ (π₀ j') b) t D₁ D₃ ε)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hb : b ∈ Icc (0:ℚ) 1)
    (hd : -S₀+pairingOffset X ℓ p₁ a b Γ π₀ j'-ε ≤ D₂)
    (hp : D₁+D₂+D₃+initialPrice ℓ (familyCenter p₁ i') w ≤
      freeMinimum X ℓ (familyCenter p₁ i')-S₀+V)
    (hw : i' ≠ j' → V+5*ε < arrivalGap X ℓ (familyCenter p₁ i') a (Γ j' a) -
      arrivalGap X ℓ (familyCenter p₁ j') a (Γ j' a)) :
    i' = j' := by
  by_contra h'
  exact (hw h').not_ge (h.gap hx hℓ hb hd hp)

theorem AccurateSegment.exit
    (h : AccurateSegment X ℓ a b w (Γ i' a) (Γ (π₀ i') b) t D₁ D₃ ε)
    (hd : -S₀+pairingOffset X ℓ p₁ a b Γ π₀ i'-ε ≤ D₂)
    (hp : D₁+D₂+D₃+initialPrice ℓ (familyCenter p₁ i') w ≤
      freeMinimum X ℓ (familyCenter p₁ i')-S₀+V) :
    arrivalGap X ℓ (familyCenter p₁ (π₀ i')) t (w t) + D₃ ≤ V+4*ε := by
  rw [pairingOffset,arrivalGap,arrivalGap] at hd
  rw [arrivalGap]
  linarith only [h.1 (familyCenter p₁ i'),h.2.2 (familyCenter p₁ (π₀ i')),hd,hp]

end FPP3
