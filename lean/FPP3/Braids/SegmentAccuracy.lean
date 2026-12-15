module

public import FPP3.Braids.ActiveSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Prices at both ends of a low-cost adjusted segment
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
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}


def FaceAccuracy (X : RationalField) (ℓ : ℝ) (a b : ℚ)
    (x₀ y₀ : Bool → BraidSpace) (δ η ε : ℝ) : Prop :=
  ∀ i : Bool, ∀ s ∈ Icc a b, ∀ x : BraidSpace,
    ((s:ℝ)-a ≤ δ → dist x (x₀ i) ≤ η → ∀ p : BraidSpace,
      |arrivalPrice X ℓ p s x - arrivalPrice X ℓ p a (x₀ i)| ≤ ε) ∧
    ((b:ℝ)-s ≤ δ → dist x (y₀ i) ≤ η →
      |departurePrice X s x - departurePrice X b (y₀ i)| ≤ ε ∧
      ∀ p : BraidSpace, |arrivalPrice X ℓ p s x - arrivalPrice X ℓ p b (y₀ i)| ≤ ε)

def AccurateSegment (X : RationalField) (ℓ : ℝ) (a b : ℚ) (w : RationalTrajectory)
    (x y : BraidSpace) (t : ℚ) (D₁ D₃ ε : ℝ) : Prop :=
  (∀ p, arrivalPrice X ℓ p a x ≤ D₁+initialPrice ℓ p w+2*ε) ∧
  departurePrice X b y ≤ D₃+2*ε ∧
  (∀ p, arrivalPrice X ℓ p t (w t) ≤ arrivalPrice X ℓ p b y+ε)

theorem ActiveSegment.accurate
    (h : ActiveSegment Y w a b (x₀ i') (y₀ i') (δ*(r:ℝ)) η T s t D₁ D₂ D₃)
    (hc : BandRestore Y X a b r C Q) (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (ha : 0 ≤ a) (hb : b ≤ 1) (hr : 0 < r) (hδ : 0 ≤ δ)
    (he : C*δ^((1:ℝ)/10)*Q ≤ ε)
    (hf : FaceAccuracy X ℓ a b x₀ y₀ (δ*(r:ℝ)) η ε) :
    AccurateSegment X ℓ a b w (x₀ i') (y₀ i') t D₁ D₃ ε := by
  obtain ⟨hl,hm,hu,hs,ht,hx',hy',h₁,_,h₃⟩ := h
  have hL := (hf i' s ⟨hl,hm.trans hu⟩ (w s)).1 hs hx'
  obtain ⟨hR,hA⟩ := (hf i' t ⟨hl.trans hm,hu⟩ (w t)).2 ht hy'
  refine ⟨fun p => ?_,?_,fun p => ?_⟩
  · have hh := hc.prefix hx hℓ p (ha.trans hl) (overlap_prefix hr hs b 0) hδ h₁
    linarith only [hh,he,(abs_le.mp (hL p)).1]
  · have hh := hc.suffix hx (hu.trans hb) (overlap_suffix hr ht a 1) hδ h₃
    linarith only [hh,he,(abs_le.mp hR).1]
  linarith only [(abs_le.mp (hA p)).2]

end FPP3
