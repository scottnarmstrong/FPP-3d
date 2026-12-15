module

public import FPP3.Braids.BoxHistory
public import FPP3.Braids.LoweringMass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price paid for adjusting a full list of boxes inside one exterior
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


def BoxLaws (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (W Q R : ℝ) (H₁ B₁ : Bool → ℝ) (p₀ q₀ : ℝ) : Prop :=
  ∀ t z b, p₀ ≤ (ν : Measure RationalField).real (boxCrossing hr W Q t z (H₁ b)) ∧
    (ν : Measure RationalField).real (boxFailure hr W Q t z R (B₁ b)) ≤
      q₀ * (ν : Measure RationalField).real (boxCrossing hr W Q t z (H₁ b))

def boxPath {r : ℚ} (hr : 0 < r) (W Q R : ℝ) (H₁ B₁ : Bool → ℝ) (N : ℕ)
    (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (U₀ : ℕ → Set RationalField) :
    RationalField → RationalField → Prop :=
  offeredPath N (fun j => a₀ j) (fun j => (a₀ j:ℝ)+(r:ℝ))
    (fun j => (ball (z₀ j) (2*W))ᶜ) U₀
    (fun j b => boxCrossing hr W Q (a₀ j) (z₀ j) (H₁ b))
    (fun j b => boxFailure hr W Q (a₀ j) (z₀ j) R (B₁ b))

theorem BoxLaws.force (h : BoxLaws ν hr W Q R H₁ B₁ p₀ q₀)
    (hν : MomentLimit ν) (hp : 0 < p₀) (hq : N*q₀ ≤ 1/10)
    (hW : 0 < W) (hQ : 0 < Q) (hR : 2 ≤ R) (hD : R*W < D)
    (hE : IsClosed E) (ho : ∀ i < N, u ≤ (a₀ i:ℝ) ∧ (a₀ i:ℝ)+(r:ℝ) ≤ v ∧
      E ⊆ (ball (z₀ i) D)ᶜ)
    (hd : ∀ i j, i < j → j < N → a₀ i+r ≤ a₀ j ∨ W+D ≤ dist (z₀ i) (z₀ j))
    (hu : ∀ i j, i ≤ j → j < N → ∃ a b, b ≤ a₀ j ∧ MeasurableSet[bandInfo a b] (U₀ i)) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      OffersForce ν u v E (boxPath hr W Q R H₁ B₁ N a₀ z₀ U₀) (loweringMass p₀ N) X := by
  apply OfferedLowerings.force (W:=fun i => (ball (z₀ i) D)ᶜ) (q:=q₀) _ hν hp hq hE
  refine ⟨?_,?_,?_⟩
  · intro i hi b
    obtain ⟨hl,ht,he⟩ := ho i hi
    obtain ⟨ha,hb⟩ := h (a₀ i) (z₀ i) b
    exact box_offer hν hr hW hQ hp ha hb hR hD hl ht he
  · intro i j hij hj
    obtain ⟨a,b,hb,hm⟩ := hu i j hij hj
    exact band_before_box hb r _ _ hm
  intro i j hij hj b
  exact boxCrossing_history hr hW hQ _ (hd i j hij hj)

end FPP3
