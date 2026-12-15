module

public import FPP3.Braids.DecisionEvents
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Preserving earlier matching probabilities under later changes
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


theorem exterior_matching (hν : MomentLimit ν) (hab : a < b)
    (hd : Disjoint (Ioo (s:ℝ) t) (Ioo (a:ℝ) b))
    (hm : exteriorInfo s t E ≤ exteriorInfo u v E')
    (hF : Measurable[exteriorInfo s t E] F) (hU : MeasurableSet[exteriorInfo s t E] A')
    (E₁ : Set BraidSpace) (A : Set RationalField) :
    let κ := renewal (ν : Measure RationalField) (exteriorInfo_le a b E₁)
    ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le u v E') X),
      (X ∈ A ↔ Y ∈ A) →
      swapChance κ F A A' X = swapChance κ F A A' Y ∧
      copyChance κ F A A' X = copyChance κ F A A' Y := by
  have he := exterior_fixed_map hν hab hd hm
    (@acceptCode_measurable RationalField (exteriorInfo s t E) A' F hF hU) E₁
  have hf := renewal_observation (ν : Measure RationalField) (exteriorInfo_le u v E')
    (hF.mono hm le_rfl)
  have hu := renewal_same (ν : Measure RationalField) (exteriorInfo_le u v E') (hm _ hU)
  filter_upwards [he,hf,hu] with X hx hx' hx''
  filter_upwards [hx,hx',hx''] with Y hy hy' hy'' ha
  exact matching_congr (hF.mono (exteriorInfo_le s t E) le_rfl)
    (exteriorInfo_le s t E _ hU) hy' ha hy'' hy

theorem InShell.prior (ha : InShell t k a b) (ha' : InShell t k' a' b')
    (hν : MomentLimit ν) (hab : a < b) (hs : shellStop t true k ≤ s)
    (hm : exteriorInfo s t (ball z (W/2))ᶜ ≤ exteriorInfo a' b' (ball z W')ᶜ)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z) (ℓ : ℝ) (p : BraidSpace) (R T B : ℝ) :
    let κ := bandRenewal ν a b z B
    let F := profileCode ℓ p s z R
    let A := decisionInput ν C Z t z k
    let U := decisionGood ν C Z ℓ p s t z k W R T
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ᵐ Y ∂(bandRenewal ν a' b' z W' X),
      X ∈ ownShell ν C Z t z k' → Y ∈ ownShell ν C Z t z k' →
      swapChance κ F A U X = swapChance κ F A U Y ∧
      copyChance κ F A U X = copyChance κ F A U Y := by
  have hh := exterior_matching hν hab (band_disjoint (Or.inl (ha.2.trans hs))) hm
    ((profileCode_rest ℓ p s t z R).mono le_sup_left le_rfl)
    (decisionGood_exterior ν C Z ℓ p z W R T hs) (ball z B)ᶜ (decisionInput ν C Z t z k)
  filter_upwards [hh,exterior_renewal hν a' b' (isOpen_ball (x := z) (ε := W')).isClosed_compl]
    with X hx hx'
  filter_upwards [hx,hx'] with Y hy hy' h₁ h₂
  exact hy (ha'.regularity hy'.2.1 hC hZ h₁ h₂ k)

end FPP3
