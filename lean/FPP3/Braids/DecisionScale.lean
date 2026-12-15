module

public import FPP3.Braids.DecisionBudget
public import FPP3.Braids.MatchingProbability
public import FPP3.Braids.ProfileResponse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A scale where the exterior decision determines the realized cut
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
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}
variable {κ L' : Kernel RationalField RationalField} {F : RationalField → ProfilePair}
    {D'₀ B'₀ : Set RationalField} {W' T' : ℝ}
variable {P₃ P₄ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
    {o₀ : MeshSite ν (1/5) n}


def DecisionScale (ν : ProbabilityMeasure RationalField) (C Z ℓ : ℝ)
    (s t : ℚ) (z : BraidSpace) (k : ℕ) (W R T B D : ℝ) :=
  0 ≤ C ∧ 0 ≤ Z ∧ 1 ≤ ℓ ∧ 0 ≤ s ∧ s < t ∧ t ≤ 1 ∧ shellStop t true k ≤ s ∧
  0 < W ∧ 0 ≤ R ∧ 0 ≤ T ∧ 30*B ≤ T/2 ∧
  ∀ X, TypicalField X → X ∈ decisionInput ν C Z t z k →
    X ∈ innerOrdinary s t z W T ∧
    ∀ p : BraidSpace, ThroughSite X ℓ p t z (30*B) D →
      CutWindow X ℓ p s (closedBall z R) (30*B)

theorem DecisionScale.cuts (h : DecisionScale ν C Z ℓ s t z k W R T B D)
    (hν : MomentLimit ν) (p : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      X ∈ decisionInput ν C Z t z k → X ∈ decisionGood ν C Z ℓ p s t z k W R T →
        ∀ i, CutWindow X ℓ (familyCenter p i) s (closedBall z R) (30*B) := by
  obtain ⟨_,_,hℓ,hs,hst,ht,_,_,_,_,hB,hg⟩ := h
  filter_upwards [hν.1.regular,hν.1.unit_budget,innerSafe_cuts hν hℓ ⟨hs,hst.le.trans ht⟩
    p z t W R T] with X hx hu he ha h₀
  exact fun i => (he h₀.2 (hg X ⟨hx,hu⟩ ha).1 i).mono hB

theorem DecisionScale.safe (h : DecisionScale ν C Z ℓ s t z k W R T B D)
    (hν : MomentLimit ν) (p : BraidSpace) :
    ∀ᵐ Y ∂(ν : Measure RationalField), Y ∈ decisionInput ν C Z t z k →
      ∀ (X : RationalField) (π₀ : Equiv.Perm Bool), WindowMatch X Y ℓ p s z R T π₀ →
        Y ∈ innerSafe ν ℓ p s t z W R T := by
  obtain ⟨_,_,hℓ,hs,hst,ht,_,hW,hR,hT,_,hg⟩ := h
  filter_upwards [hν.1.regular,hν.1.unit_budget,innerSafe_match hν hℓ ⟨hs,hst.le.trans ht⟩
    hst hW hR hT p z] with Y hy hu he ha
  exact he (hg Y ⟨hy,hu⟩ ha).1

theorem DecisionScale.lower (h : DecisionScale ν C Z ℓ s t z k W R T B D)
    (hν : MomentLimit ν) (p : BraidSpace) (ha : InShell t k a b) (R₀ : ℝ) (hp : 0 ≤ p₀) :
    let κ := bandRenewal ν a b z R₀
    ∀ᵐ X ∂(ν : Measure RationalField), X ∈ decisionInput ν C Z t z k →
      (κ X).real (ownShell ν C Z t z k)ᶜ ≤ p₀/2 →
      MatchingLaw (κ X) X ℓ p s z R T p₀ →
      (p₀/2)^2 ≤ copyChance κ (profileCode ℓ p s z R) (decisionInput ν C Z t z k)
        (decisionGood ν C Z ℓ p s t z k W R T) X := by
  have hh := h.safe hν p
  obtain ⟨hC,hZ,hℓ,_,_,_,_,_,hR,_⟩ := h
  filter_upwards [hν.1.regular,renewal_lift (exteriorInfo_le a b (ball z R₀)ᶜ) hh,
    exterior_renewal hν a b (isOpen_ball (x:=z) (ε:=R₀)).isClosed_compl] with X hx hv hu hA he hm
  refine MatchingLaw.weight (κ:=bandRenewal ν a b z R₀) hm hx (zero_le_one.trans hℓ) hR hp hC hZ ha hA he ?_
  filter_upwards [hv,hu] with Y hy hy'
  exact ⟨hy'.1,hy'.2.1,fun h => hy h X⟩

end FPP3
