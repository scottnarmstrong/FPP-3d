module

public import FPP3.Braids.DecisionEvents
public import FPP3.Braids.MeshMass
public import FPP3.Braids.CutTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translation of the two code comparisons into identities for the actual site functions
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


def MeshWinner (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ)
    (p : BraidSpace) (d B : ℝ) (P₃ P₄ : RationalField → RationalTrajectory)
    (o : MeshSite ν (1/5) n) (X : RationalField) :=
  WinnerPair X (2^n) (o.1.val+1) ℓ 0 p ((2^n:ℕ):ℝ) d B (P₃ X) (P₄ X)

theorem MeshWinner.regular (hx : MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ X) :
    RegularField X := hx.1.1

theorem CutWindow.mono (h : CutWindow X ℓ p₁ s E T) (hu : U ≤ T) :
    CutWindow X ℓ p₁ s E U := fun w hw => h w (hw.mono hu)

theorem PairedShift.site_copy (h : PairedShift X Y ℓ p₁ s z E directPerm)
    (hx : MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ X)
    (hy : MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ Y)
    (hℓ : 1 ≤ ℓ) (hB : 0 ≤ B) (hs : 0 ≤ s) (ht : s ≤ meshSiteTime o₀)
    (he : restrictRational s 1 X = restrictRational s 1 Y)
    (h₁ : ∀ i, CutWindow X ℓ (familyCenter p₁ i) s E (30*B))
    (h₂ : ∀ i, CutWindow Y ℓ (familyCenter p₁ i) s E (30*B)) (e₀ : BraidSpace) :
    meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X = meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ Y := by
  have hp := (h false).match he (h₁ false) (h₂ false)
  have hq := (h true).match he (h₁ true) (h₂ true)
  exact (hp.transfer hq hx hy hB hℓ (by positivity) o₀.1.isLt (Nat.succ_pos _)
    hs ht e₀ (motionWidth ν (1/5) n) o₀.2.val).2.symm

theorem PairedShift.site_swap (h : PairedShift X Y ℓ p₁ s z E swapPerm)
    (hx : MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ X)
    (hy : MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ Y)
    (hℓ : 1 ≤ ℓ) (hB : 0 ≤ B) (hs : 0 ≤ s) (ht : s ≤ meshSiteTime o₀)
    (he : restrictRational s 1 X = restrictRational s 1 Y)
    (h₁ : ∀ i, CutWindow X ℓ (familyCenter p₁ i) s E (30*B))
    (h₂ : ∀ i, CutWindow Y ℓ (familyCenter p₁ i) s E (30*B)) (e₀ : BraidSpace) :
    meshSigned ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X = -meshSigned ν n ℓ p₁ e₀ d B P₃ P₄ o₀ Y := by
  have hp := (h true).match he (h₁ false) (h₂ true)
  have hq := (h false).match he (h₁ true) (h₂ false)
  have hh := (hp.exchange hq hx (WinnerPair.swap hy) hB hℓ (by positivity)
    o₀.1.isLt (Nat.succ_pos _) hs ht e₀ (motionWidth ν (1/5) n) o₀.2.val).1
  exact ((congrArg Neg.neg hh).trans (neg_neg _)).symm

end FPP3
