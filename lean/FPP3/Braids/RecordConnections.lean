module

public import FPP3.Braids.CrossedGuides
public import FPP3.Braids.SimultaneousGuides
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common conditional bound for both pairings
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


def SpacedPair (z : BraidSpace) (R σ : ℝ) (x₀ : Bool → BraidSpace) : Prop :=
  (∀ p, dist (x₀ p) z ≤ R) ∧ σ ≤ dist (x₀ true) (x₀ false)

theorem SpacedPair.permute (h : SpacedPair z R σ x₀) (π₀ : Equiv.Perm Bool) :
    SpacedPair z R σ (x₀ ∘ π₀) := by
  refine ⟨fun p => h.1 _,?_⟩
  have hh : π₀ true ≠ π₀ false := π₀.injective.ne (by decide)
  rw [Function.comp_apply,Function.comp_apply]
  generalize π₀ true = i at hh ⊢
  generalize π₀ false = j at hh ⊢
  cases i <;> cases j
  · contradiction
  · rw [dist_comm]; exact h.2
  · exact h.2
  contradiction

def BandConnections (ν : ProbabilityMeasure RationalField) (t₀ a b : ℚ) (z : BraidSpace)
    (R σ D₄ M H D δ η ε p₀ ξ : ℝ) : Prop :=
  let W₀ := localWidth ν t₀
  let Q₀ := localGauge ν t₀
  ∃ A : Set RationalField, MeasurableSet[bandInfo a b] A ∧
    (ν : Measure RationalField).real A ≤ ξ ∧
    ∃ S₀, D*Q₀ ≤ S₀ ∧ ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A →
    ∀ x₀ y₀, SpacedPair z (R*W₀) (σ*W₀) x₀ → SpacedPair z (R*W₀) (σ*W₀) y₀ →
    ∀ π₀ : Equiv.Perm Bool, ∀ ω : Bool → ℝ, (∀ p, |ω p| ≤ D*Q₀) →
      let μ := renewal (ν : Measure RationalField) (exteriorInfo_le a b (ball z (D₄*W₀))ᶜ) X
      BandSuccess μ p₀ X a b z (D₄*W₀) t₀ M Q₀ x₀ (y₀ ∘ π₀)
        S₀ (H*Q₀) (δ*(t₀:ℝ)) (η*W₀) (ε*Q₀) ω

theorem UniformAdjustment.connections
    (h : UniformAdjustment α D₄ (σ/4) (6*R/α) M H D δ η ε p₀ ξ)
    (hR : 0 ≤ R) (hα : 0 < α) (hD : 2*R+σ/4 ≤ D₄)
    (hp : 0 < p₀) (hν : MomentLimit ν) (hi : NearRecord ν (1/5) i)
    (ht : t₀ = i.val.2-i.val.1) (hb : BandDuration t₀ a b α)
    (z : BraidSpace) (hη : η < η') (hε : ε < ε') :
    BandConnections ν t₀ a b z R σ D₄ M H D δ η' ε' (p₀/2) ξ := by
  let W := localWidth ν t₀
  have he : (t₀:ℝ) = stepSize i := by rw [ht,stepSize_rat]
  have hu : 0 < (t₀:ℝ) := he.symm ▸ stepSize_pos i
  have hW : 0 < W := localWidth_pos hν hu (he.trans_le hi.1)
  have hc := (mul_pos hα hu).trans_le hb.1
  have hab : a < b := by exact_mod_cast sub_pos.mp hc
  obtain ⟨A,hA,hp',S,hS,hh⟩ := h.simultaneous hp hν hi ht hab hb z hη hε
  refine ⟨A,hA,hp',S,hS,?_⟩
  filter_upwards [hh] with X hx
  intro hX x₀ y₀ hx₀ hy₀ π₀ ω hω
  have hy := hy₀.permute π₀
  have hs : 4*(σ/4*W) = σ*W := by ring
  have hd : 2*(R*W)+σ/4*W ≤ D₄*W := by
    linarith only [mul_le_mul_of_nonneg_right hD hW.le]
  have hl : 6*(R*W)/((b:ℝ)-a) ≤ (6*R/α)*W/(t₀:ℝ) := by
    refine (div_le_div_of_nonneg_left (by positivity) (mul_pos hα hu) hb.1).trans_eq ?_
    ring
  obtain ⟨Φ,hΦ,h₁,h₂⟩ := guides_between hab (mul_nonneg hR hW.le) hx₀.1 hy.1
    (hs.trans_le hx₀.2) (hs.trans_le hy.2) hd hl
  have hh' := hx hX Φ hΦ ω hω
  rw [h₁,h₂] at hh'
  exact hh'

end FPP3
