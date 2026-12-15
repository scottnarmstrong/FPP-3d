module

public import FPP3.Braids.MatchWindow
public import FPP3.Braids.EligibleScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive conditional cost for each permutation at a fixed band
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


def MatchingLaw (μ : Measure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (s : ℚ) (z : BraidSpace) (R T p₀ : ℝ) :=
  ∀ π₀ : Equiv.Perm Bool, ∀ G, (∀ Z, WindowMatch X Z ℓ p s z R T π₀ → Z ∈ G) →
    p₀ ≤ μ.real G

theorem MatchBand.law
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂)
    (he : EligibleBand ν X r a b z (visitBound L₀ 1) σ D₄ M H D δ η ε p₀) :
    MatchingLaw (bandRenewal ν a b z (D₄*localWidth ν r) X) X ℓ p₁ s z
      (J*localWidth ν r) (ε*localGauge ν r) p₀ := by
  obtain ⟨S₀,hs,hh⟩ := he
  intro π₀ G hG
  have ha := h.2.2.2.2.2.2.2.2.2.2.1
  have hb := h.2.2.2.2.2.2.2.2.2.2.2
  have hm := hh (fun i => Γ i a) (fun i => Γ i b) ha hb π₀
    (pairingOffset X ℓ p₁ a b Γ π₀) (h.offset hν hp π₀)
  exact hm G (fun Y Z he' => hG Z (h.window (π₀ := π₀) hν hp he' hs))

noncomputable def incomingKernel (ν : ProbabilityMeasure RationalField) (r t : ℚ)
    (z : BraidSpace) (k N : ℕ) (D₄ : ℝ) (i : Fin N) :=
  bandRenewal ν (incomingFace r t k N i.val) (incomingFace r t k N (i.val+1)) z
    (D₄*localWidth ν r)

def MatchingScale (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p z : BraidSpace) (r t s : ℚ) (k N : ℕ) (D₄ J ε p₀ : ℝ) :=
  ∃ i : Fin N, MatchingLaw (incomingKernel ν r t z k N D₄ i X) X ℓ p s z
    (J*localWidth ν r) (ε*localGauge ν r) p₀

end FPP3
