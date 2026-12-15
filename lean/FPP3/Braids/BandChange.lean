module

public import FPP3.Braids.ObservedBudget
public import FPP3.Braids.RoundedTargets
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transferring a prescribed saving to the ordinary conditional sample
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


def BandChange (X Y Z : RationalField) (a b : ℚ) (z : BraidSpace) (R : ℝ)
    (t₀ : ℚ) (M Q₀ : ℝ) (x₀ y₀ : Bool → BraidSpace)
    (S₀ H δ η ε : ℝ) (ω : Bool → ℝ) : Prop :=
  TypicalField Y ∧ SameTimeExterior a b X Y ∧ SameSpatialActions (ball z R)ᶜ X Y ∧
  FreshBand Y a b (closedBall z (2*R)) t₀ M Q₀ ∧ TypicalField Z ∧
  TunedBand Y Z (closedBall z R) a b x₀ y₀ S₀ H δ η ε ω

def BandSuccess (μ : Measure RationalField) (p₀ : ℝ) (X : RationalField)
    (a b : ℚ) (z : BraidSpace) (R : ℝ)
    (t₀ : ℚ) (M Q₀ : ℝ) (x₀ y₀ : Bool → BraidSpace)
    (S₀ H δ η ε : ℝ) (ω : Bool → ℝ) : Prop :=
  ∀ G, (∀ Y Z, BandChange X Y Z a b z R t₀ M Q₀ x₀ y₀ S₀ H δ η ε ω → Z ∈ G) →
    p₀ ≤ μ.real G

theorem BandForcing.success
    (h : BandForcing ν a b (closedBall z R) (ball z R)ᶜ r P₀ Q (M*Q₀)
      x₀ y₀ S₀ H δ η ε ω p₀ X)
    (ht : 0 < t₀) (hb : b ≤ a+t₀) (hR : 0 ≤ R) (hM : 0 ≤ M) (hQ : 0 ≤ Q₀)
    (hμ : μ = renewal (ν : Measure RationalField) (exteriorInfo_le a b (ball z R)ᶜ) X)
    (hz : ∀ᵐ Z ∂μ, TypicalField Z)
    (hc : μ.real ({Y | ¬ FreshBand Y a b (closedBall z (2*R)) t₀ M Q₀} ∪
      {Y | ¬ BandPrice Y a b (closedBall z R) r P₀ Q}) ≤ 1/10) :
    BandSuccess μ p₀ X a b z R t₀ M Q₀ x₀ y₀ S₀ H δ η ε ω := by
  subst μ
  intro G hG
  let G' := {Z | TypicalField Z → Z ∈ G}
  have he : G' =ᵐ[renewal (ν : Measure RationalField) (exteriorInfo_le a b (ball z R)ᶜ) X] G := by
    filter_upwards [hz] with Z hZ
    exact propext ⟨fun h => h hZ,fun h _ => h⟩
  rw [← measureReal_congr he]
  refine h _ _ hc ?_ ?_
  · intro Y hy
    have hu : FreshBand Y a b (closedBall z (2*R)) t₀ M Q₀ :=
      of_not_not fun h' => hy (Or.inl h')
    exact ⟨of_not_not fun h' => hy (Or.inr h'),hu.uniform ht hb hM hQ
      (closedBall_subset_closedBall (by linarith))⟩
  intro Y Z hy hY h₁ h₂ h₃ hZ
  exact hG Y Z ⟨hY,h₁,h₂,of_not_not fun h' => hy (Or.inl h'),hZ,h₃⟩

theorem BandSuccess.relax
    (h : BandSuccess μ p₀ X a b z R t₀ M Q₀ x₀ y₀ S₀ H δ η ε ω)
    (hd : δ ≤ δ') (he : η ≤ η') (hω : ∀ p, |ω p-ω' p| + ε ≤ ε') :
    BandSuccess μ p₀ X a b z R t₀ M Q₀ x₀ y₀ S₀ H δ' η' ε' ω' := by
  intro G hG
  refine h G ?_
  rintro Y Z ⟨hY,ht,hs,hf,hZ,hu⟩
  exact hG Y Z ⟨hY,ht,hs,hf,hZ,hu.relax hd he hω⟩

end FPP3
