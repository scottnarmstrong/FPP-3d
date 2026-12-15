module

public import FPP3.Braids.DecisionEvents
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A lower bound for the product of the two atomic matching probabilities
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
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}
variable {κ L' : Kernel RationalField RationalField} {F : RationalField → ProfilePair}
    {D'₀ B'₀ : Set RationalField} {W' T' : ℝ}


theorem MatchingLaw.atom [IsMarkovKernel κ]
    (h : MatchingLaw (κ X) X ℓ p₁ s z R T p₀)
    (hx : RegularField X) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R)
    (hv : (κ X).real Aᶜ ≤ p₀/2)
    (hh : ∀ᵐ Y ∂(κ X), RegularField Y ∧
      (Y ∈ A → ∀ π₀, WindowMatch X Y ℓ p₁ s z R T π₀ → Y ∈ A')) (π₀ : Equiv.Perm Bool) :
    p₀/2 ≤ profileAtom κ (profileCode ℓ p₁ s z R) A' π₀ X := by
  let F := profileCode ℓ p₁ s z R
  let E := {Y | WindowMatch X Y ℓ p₁ s z R T π₀}
  let G := {Y | Y ∈ A' ∧ F Y = F X ∘ π₀}
  have hm : E ≤ᵐ[κ X] Aᶜ ∪ G := by
    filter_upwards [hh] with Y hy hw
    by_cases hA : Y ∈ A
    · exact Or.inr ⟨hy.2 hA _ hw,((profileCode_shift hx hy.1 hℓ hR).mp hw.1).symm⟩
    exact Or.inl hA
  have he := (h π₀ E (fun _ hw => hw)).trans
    ((ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hm)).trans
      (measureReal_union_le Aᶜ G))
  rw [profileAtom_eq]
  change p₀/2 ≤ (κ X).real G
  linarith only [hv,he]

theorem MatchingLaw.weight [IsMarkovKernel κ]
    (h : MatchingLaw (κ X) X ℓ p₁ s z R T p₀)
    (hx : RegularField X) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R) (hp : 0 ≤ p₀)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z) (ha : InShell t k a b)
    (hA : X ∈ decisionInput ν C Z t z k)
    (hv : (κ X).real (ownShell ν C Z t z k)ᶜ ≤ p₀/2)
    (hh : ∀ᵐ Y ∂(κ X), RegularField Y ∧ SameTimeExterior a b X Y ∧
      (Y ∈ decisionInput ν C Z t z k →
        ∀ π₀, WindowMatch X Y ℓ p₁ s z R T π₀ → Y ∈ innerSafe ν ℓ p₁ s t z W R T)) :
    (p₀/2)^2 ≤ copyChance κ (profileCode ℓ p₁ s z R) (decisionInput ν C Z t z k)
      (decisionGood ν C Z ℓ p₁ s t z k W R T) X := by
  refine copyChance_lower hA (by positivity) (h.atom hx hℓ hR hv ?_)
  filter_upwards [hh] with Y hy
  exact ⟨hy.1,fun h₀ π₀ hw =>
    ⟨h₀,hy.2.2 (ShellRegular.replace hA ha hy.2.1 hC hZ h₀) π₀ hw⟩⟩

end FPP3
