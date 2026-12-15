module

public import FPP3.Braids.ShellReplacement
public import FPP3.Braids.InteriorDecision
public import FPP3.Braids.WeightedCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable tests for the two profile matches at a selected band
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


def decisionInput (ν : ProbabilityMeasure RationalField) (C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (k : ℕ) :=
  {X | ShellRegular ν (1/5) C Z t z k X}

def decisionGood (ν : ProbabilityMeasure RationalField) (C Z ℓ : ℝ)
    (p : BraidSpace) (s t : ℚ) (z : BraidSpace) (k : ℕ) (W R T : ℝ) :=
  ownShell ν C Z t z k ∩ innerSafe ν ℓ p s t z W R T

theorem decisionInput_measurable (ν : ProbabilityMeasure RationalField) (C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (k : ℕ) :
    MeasurableSet (decisionInput ν C Z t z k) :=
  shellRegular_measurable _ _ _ _ _ _ _

theorem decisionGood_measurable (ν : ProbabilityMeasure RationalField) (C Z ℓ : ℝ)
    (p : BraidSpace) (s t : ℚ) (z : BraidSpace) (k : ℕ) (W R T : ℝ) :
    MeasurableSet (decisionGood ν C Z ℓ p s t z k W R T) :=
  ((bandInfo_le _ _) _ (ownShell_band ν C Z t z k)).inter
    ((exteriorInfo_le _ _ _) _ (innerSafe_exterior ν ℓ p s t z W R T))

theorem decisionGood_exterior (ν : ProbabilityMeasure RationalField) (C Z ℓ : ℝ)
    (p : BraidSpace) (z : BraidSpace) (W R T : ℝ)
    (hs : shellStop t true k ≤ s) :
    MeasurableSet[exteriorInfo s t (ball z (W/2))ᶜ] (decisionGood ν C Z ℓ p s t z k W R T) :=
  ((le_sup_left : restInfo s t ≤ exteriorInfo s t (ball z (W/2))ᶜ) _
    (disjoint_band_info (band_disjoint (Or.inl hs)) _ (ownShell_band ν C Z t z k))).inter
    (innerSafe_exterior ν ℓ p s t z W R T)

theorem profileCode_measurable (ℓ : ℝ) (p : BraidSpace) (s : ℚ) (z : BraidSpace) (R : ℝ) :
    Measurable (profileCode ℓ p s z R) :=
  (profileCode_rest ℓ p s s z R).mono (restInfo_le s s) le_rfl

theorem decisionInput_own (h : X ∈ decisionInput ν C Z t z k) :
    X ∈ ownShell ν C Z t z k := h true k

theorem InShell.replacement (ha : InShell t k a b) (he : SameTimeExterior (a:ℝ) b X Y)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z) (hx : X ∈ decisionInput ν C Z t z k)
    (hy : Y ∈ decisionGood ν C Z ℓ p₁ s t z k W R T) :
    Y ∈ decisionInput ν C Z t z k :=
  ShellRegular.replace hx ha he hC hZ hy.1

theorem InShell.reversible (ha : InShell t k a b) (he : SameTimeExterior (a:ℝ) b X Y)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z) (F : RationalField → ProfilePair)
    (ℓ : ℝ) (p z : BraidSpace) (s : ℚ) (W R T : ℝ) :
    let A := decisionInput ν C Z t z k
    let U := decisionGood ν C Z ℓ p s t z k W R T
    (X,Y) ∈ swapRelation F A U ↔ (Y,X) ∈ swapRelation F A U :=
  ⟨fun h => swapRelation_symm h (ha.replacement he hC hZ h.1.1 h.2.1),
    fun h => swapRelation_symm h (ha.replacement he.symm hC hZ h.1.1 h.2.1)⟩

end FPP3
