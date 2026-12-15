module

public import FPP3.Braids.MatchingLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single incoming band realizes both permutations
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


theorem EligibleScale.match
    (he : EligibleScale ν X r t z k N L₀ σ D₄ M H D δ η ε p₀)
    (hx : TypicalField X) (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ)
    (hN : 0 < N) (hf : visitModulus L₀ 1 * √(1/4/(N:ℝ)) ≤ σ/2)
    (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂)
    (hc : StableScale ν X ℓ p₁ r t z L₀ (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8))
    (hw : WitnessPair X ℓ p₁ t z D' K Γ)
    (hD : D' ≤ J/8*localWidth ν r) (hK : K ≤ ε*localGauge ν r)
    (hv : (r:ℝ)^((21:ℝ)/100)*matchExtent L₀ D₄ ≤ 1)
    (hs : localTime r t s ∈ Icc (-1/5:ℚ) 0)
    (ht : |(localTime r t s:ℝ)| ≤ J)
    (hm : visitModulus L₀ 1*√|(localTime r t s:ℝ)| ≤ J/8) :
    MatchingScale ν X ℓ p₁ z r t s k N D₄ J ε p₀ := by
  obtain ⟨⟨hr,hh⟩,hg⟩ := he
  have h₀ : (0:ℝ) < r := by exact_mod_cast hr
  have h₁ := (hc.1.past hr).1
  have hW := localWidth_pos hν h₀ h₁
  have hQ := localGauge_pos hν h₀ h₁
  have ht' : J/8 ≤ 1 ∧ ε ≤ 1 := by
    obtain ⟨_,_,_,_,_,hJ,_,_,hτ,_,_,hε,_⟩ := hp
    constructor <;> linarith only [hJ,hτ,hε]
  have hD' := hD.trans ((mul_le_mul_of_nonneg_right ht'.1 hW.le).trans_eq (one_mul _))
  have hK' := hK.trans ((mul_le_mul_of_nonneg_right ht'.2 hQ.le).trans_eq (one_mul _))
  obtain ⟨i,ha,hb⟩ := hw.separated hx hν hℓ hr hc.1 hp.1 hD' hK' hh hN hf
  have hb' : MatchBand ν X ℓ p₁ z r t (incomingFace r t k N i.val)
      (incomingFace r t k N (i.val+1)) s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ :=
    ⟨hx,hℓ,hc,hw,hD,hK,hv,incoming_placed hr t k hN i hs,ht,hm,ha,hb⟩
  exact ⟨i,hb'.law hν hp (hg i)⟩

end FPP3
