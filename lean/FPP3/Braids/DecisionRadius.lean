module

public import FPP3.Braids.DecisionScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantitative assumptions for a valid exterior decision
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
variable {P₃ P₄ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
    {o₀ : MeshSite ν (1/5) n}


theorem DecisionBudget.scale (h : DecisionBudget ν C Z L₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hJ : 0 < J) (hJ' : J ≤ 1) (hε : 0 < ε) (hε' : ε ≤ 1)
    (hr : 0 < r) (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (h₀ : 12*r ≤ t) (ht : t ≤ 1) (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (ha : shellStop t true k ≤ s) (hs : s < t)
    (hl : -2 ≤ localTime r t s)
    (hm : visitModulus L₀ 1*√|(localTime r t s:ℝ)| ≤ J/8)
    (he : localErrorBound L₀ 13 1 * |(localTime r t s:ℝ)|^((1:ℝ)/10) ≤ ε/16)
    (hD : D ≤ J/8*localWidth ν r) (hB : 30*B ≤ (ε*localGauge ν r)/2) (z : BraidSpace) :
    DecisionScale ν C Z ℓ s t z k (localWidth ν r) (J*localWidth ν r)
      (ε*localGauge ν r) B D := by
  obtain ⟨hC,hZ,hL,hg⟩ := h
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hr' := hk.2.trans (dyadicSize_le k)
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have h₁ : localTime r t s ≤ 0 := by
    rw [localTime,div_le_iff₀ hr]
    linarith only [hs]
  have hs' : 0 ≤ s := by
    rw [localTime,le_div_iff₀ hr] at hl
    linarith only [hl,h₀,hr]
  refine ⟨hC,hZ,hℓ,hs',hs,ht,ha,hW,by positivity,by positivity,hB,?_⟩
  intro X hx hA
  have hc := hg k r t z ℓ hr hk h₀ ht hv X hx.1 hA
  refine ⟨hc.ordinary hν hL hl he,fun p hw => ?_⟩
  have hD' : D ≤ localWidth ν r := by
    linarith only [hW,hD,mul_le_mul_of_nonneg_right hJ' hW.le]
  have hB' : 30*B ≤ localGauge ν r := by
    linarith only [hQ,hB,mul_le_mul_of_nonneg_right hε' hQ.le]
  exact hw.past_cut hx hν hℓ hc hL hD' hB' ⟨hl,h₁⟩ le_rfl hm
    (by linarith only [hD,mul_pos hJ hW])

end FPP3
