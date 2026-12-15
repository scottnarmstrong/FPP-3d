module

public import FPP3.Braids.WitnessPair
public import FPP3.Braids.ThroughNear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Subtracting each family's free price from its arrival profile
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


noncomputable def arrivalGap (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ)
    (x : BraidSpace) := arrivalPrice X ℓ p a x - freeMinimum X ℓ p

noncomputable def pairingOffset (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a b : ℚ)
    (Γ : Bool → RationalTrajectory) (π₀ : Equiv.Perm Bool) (i : Bool) :=
  arrivalGap X ℓ (familyCenter p (π₀ i)) b (Γ (π₀ i) b) -
    arrivalGap X ℓ (familyCenter p i) a (Γ i a)

theorem arrivalGap_lower (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (ha : a ∈ Icc (0:ℚ) 1) (p x : BraidSpace) :
    0 ≤ arrivalGap X ℓ p a x + departurePrice X a x := by
  have he := freeMinimum_le_through hx.1.1 hx.1.2.1 hx.2 hℓ p x ha
  rw [throughPrice] at he
  rw [arrivalGap]
  linarith only [he]

theorem FreeNear.arrivalGap (hw : FreeNear X ℓ p₁ K w)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1) :
    arrivalGap X ℓ p₁ a (w a) + departurePrice X a (w a) ≤ K := by
  have he := hw.through hx.1.1 hx.1.2.1 hx.2 hℓ ha
  rw [throughPrice] at he
  rw [FPP3.arrivalGap]
  linarith only [he]

theorem arrivalGap_near (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (he : arrivalGap X ℓ p₁ a x + departurePrice X a x ≤ K) :
    ∃ w, w a = x ∧ FreeNear X ℓ p₁ K w := by
  refine (through_near_iff hx.1.1 hx.1.2.1 hx.2 hℓ ha).mp ?_
  rw [arrivalGap] at he
  rw [throughPrice]
  linarith only [he]

theorem WitnessPair.offset (h : WitnessPair X ℓ p₁ t z D K Γ)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (ha : a ∈ Icc (0:ℚ) 1) (hb : b ∈ Icc (0:ℚ) 1) (π₀ : Equiv.Perm Bool) (i : Bool)
    (he : |departurePrice X a (Γ i a) - departurePrice X b (Γ (π₀ i) b)| ≤ C) :
    |pairingOffset X ℓ p₁ a b Γ π₀ i| ≤ K+C := by
  have hl := (h.1 i).1.arrivalGap hx hℓ ha
  have hr := (h.1 (π₀ i)).1.arrivalGap hx hℓ hb
  have h₁ := arrivalGap_lower hx hℓ ha (familyCenter p₁ i) (Γ i a)
  have h₂ := arrivalGap_lower hx hℓ hb (familyCenter p₁ (π₀ i)) (Γ (π₀ i) b)
  rw [pairingOffset]
  exact abs_le.mpr ⟨by linarith only [hl,h₂,(abs_le.mp he).1],
    by linarith only [hr,h₁,(abs_le.mp he).2]⟩

end FPP3
