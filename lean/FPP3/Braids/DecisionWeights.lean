module

public import FPP3.Braids.DecisionSpacing
public import FPP3.Braids.SiteTrial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The matching weights indexed by scales and bands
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
variable {Rel : RationalField → RationalField → Prop} {U' V' : Set RationalField}
variable {Pₐ : ℕ} {S₀' : Finset ℕ}


noncomputable def swapWeight (ν : ProbabilityMeasure RationalField) (C Z ℓ : ℝ) (p : BraidSpace)
    (t : ℚ) (z : BraidSpace) (D₄ J ε : ℝ) (m : ℕ) (r₀ : ℕ → ℚ) (k : ℕ) (i : Fin N) :=
  let s := decisionCut t k m
  let W := localWidth ν (r₀ k)
  let R := J*W
  let T := ε*localGauge ν (r₀ k)
  let κ := incomingKernel ν (r₀ k) t z k N D₄ i
  let F := profileCode ℓ p s z R
  let A := decisionInput ν C Z t z k
  let U := decisionGood ν C Z ℓ p s t z k W R T
  swapChance κ F A U

noncomputable def copyWeight (ν : ProbabilityMeasure RationalField) (C Z ℓ : ℝ) (p : BraidSpace)
    (t : ℚ) (z : BraidSpace) (D₄ J ε : ℝ) (m : ℕ) (r₀ : ℕ → ℚ) (k : ℕ) (i : Fin N) :=
  let s := decisionCut t k m
  let W := localWidth ν (r₀ k)
  let R := J*W
  let T := ε*localGauge ν (r₀ k)
  let κ := incomingKernel ν (r₀ k) t z k N D₄ i
  let F := profileCode ℓ p s z R
  let A := decisionInput ν C Z t z k
  let U := decisionGood ν C Z ℓ p s t z k W R T
  copyChance κ F A U

def EarlierWeights {Ω : Type*} (P Q : ℕ → Fin N → Ω → ℝ)
    (S : Finset ℕ) (Pₐ k : ℕ) (X Y : Ω) : Prop :=
  ∀ j ∈ S, j+Pₐ ≤ k → ∀ i, P j i X = P j i Y ∧ Q j i X = Q j i Y

theorem DecisionSpacing.prior (h : DecisionSpacing ν D₄ m Pₐ) (hν : MomentLimit ν)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z) (hkk : k+Pₐ ≤ k')
    (hk : (S' k:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (hk' : (S' k':ℝ) ∈ Ioc (dyadicSize (k'+1)) (dyadicSize k'))
    (i j : Fin N) (t : ℚ) (z p₁ : BraidSpace) (ℓ J ε : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ᵐ Y ∂(incomingKernel ν (S' k') t z k' N D₄ j X),
      X ∈ ownShell ν C Z t z k' → Y ∈ ownShell ν C Z t z k' →
      swapWeight ν C Z ℓ p₁ t z D₄ J ε m S' k i X = swapWeight ν C Z ℓ p₁ t z D₄ J ε m S' k i Y ∧
      copyWeight ν C Z ℓ p₁ t z D₄ J ε m S' k i X = copyWeight ν C Z ℓ p₁ t z D₄ J ε m S' k i Y := by
  have hr : 0 < S' k := by exact_mod_cast (dyadicSize_pos _).trans hk.1
  have hr' : 0 < S' k' := by exact_mod_cast (dyadicSize_pos _).trans hk'.1
  have ha := incoming_in_shell hr hk t i
  have ha' := incoming_in_shell hr' hk' t j
  have hm := h hkk hk hk' ha' z
  exact ha.prior ha' hν (incomingFace_strict hr t k (Fin.pos i) (Nat.lt_succ_self _))
    (shellStop_decisionCut t k m) hm hC hZ ℓ p₁ (J*localWidth ν (S' k))
    (ε*localGauge ν (S' k)) (D₄*localWidth ν (S' k))

end FPP3
