module

public import FPP3.Braids.ArrivalGap
public import FPP3.Braids.BandEnds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Offers to the two families after the adjustment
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
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}


def PairedChange (X Y Z : RationalField) (ℓ : ℝ) (p z : BraidSpace) (a b r : ℚ)
    (R M Q : ℝ) (Γ : Bool → RationalTrajectory) (π₀ : Equiv.Perm Bool)
    (S₀ H δ η ε : ℝ) : Prop :=
  BandChange X Y Z a b z R r M Q (fun i => Γ i a) (fun i => Γ (π₀ i) b)
    S₀ H δ η ε (pairingOffset X ℓ p a b Γ π₀)

theorem PairedChange.offer
    (h : PairedChange X Y Z₁ ℓ p₁ z a b r R M Q Γ π₀ S₀ H δ η ε)
    (ha : 0 ≤ a) (hab : a < b) (hℓ : 1 ≤ ℓ) (i : Bool) :
    arrivalPrice Z₁ ℓ (familyCenter p₁ i) b (Γ (π₀ i) b) ≤
      freeMinimum X ℓ (familyCenter p₁ i) - S₀ + ε +
      arrivalGap X ℓ (familyCenter p₁ (π₀ i)) b (Γ (π₀ i) b) := by
  have he := BandChange.arrival h ha hab (zero_le_one.trans hℓ) (familyCenter p₁ i) i
  rw [pairingOffset,arrivalGap,arrivalGap] at he
  rw [arrivalGap]
  linarith only [he]

theorem PairedChange.minimum
    (h : PairedChange X Y Z₁ ℓ p₁ z a b r R M Q Γ π₀ S₀ H δ η ε)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1)
    (hw : WitnessPair X ℓ p₁ t z D K Γ) (i : Bool) :
    freeMinimum Z₁ ℓ (familyCenter p₁ i) ≤ freeMinimum X ℓ (familyCenter p₁ i) - S₀ + ε + K := by
  have hz : TypicalField Z₁ := h.2.2.2.2.1
  have ht : b ∈ Icc (0:ℚ) 1 := ⟨ha.trans hab.le,hb⟩
  have hu := freeMinimum_le_through hz.1.1 hz.1.2.1 hz.2 hℓ (familyCenter p₁ i)
    (Γ (π₀ i) b) ht
  rw [throughPrice,← departurePrice_future ((BandChange.exterior h).future le_rfl) le_rfl] at hu
  linarith only [hu,h.offer ha hab hℓ i,(hw.1 (π₀ i)).1.arrivalGap hx hℓ ht]

def WindowOffer (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (b s : ℚ)
    (y x : BraidSpace) (V : ℝ) : Prop :=
  arrivalGap X ℓ p b y + rationalCost X b s y x + departurePrice X s x ≤ V

theorem PairedChange.through
    (h : PairedChange X Y Z₁ ℓ p₁ z a b r R M Q Γ π₀ S₀ H δ η ε)
    (hℓ : 1 ≤ ℓ) (ha : 0 ≤ a) (hab : a < b) (hb : b < s)
    (hw : WindowOffer X ℓ (familyCenter p₁ (π₀ i')) b s (Γ (π₀ i') b) x V) :
    throughPrice Z₁ ℓ (familyCenter p₁ i') s x ≤
      freeMinimum X ℓ (familyCenter p₁ i') - S₀ + ε + V := by
  have hz : TypicalField Z₁ := h.2.2.2.2.1
  have he := arrivalPrice_chord hz.1.1 hz.1.2.1 (zero_le_one.trans hℓ)
    (familyCenter p₁ i') (ha.trans hab.le) hb (Γ (π₀ i') b) x
  rw [← (BandChange.exterior h).cost le_rfl hb] at he
  rw [throughPrice,← departurePrice_future ((BandChange.exterior h).future hb.le) le_rfl]
  rw [WindowOffer] at hw
  linarith only [he,h.offer ha hab hℓ i',hw]

end FPP3
