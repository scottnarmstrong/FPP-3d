module

public import FPP3.Braids.DepthConditions
public import FPP3.Braids.ConditionalAdjustment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform price prescription for a band of any allowed duration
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


def NestedProgram (ν : ProbabilityMeasure RationalField) (t₀ r : ℚ)
    (W₀ Q₀ W Q T P α D₄ J L₀ M H D δ η ε p₀ : ℝ) : Prop :=
  D₄*W₀ ≤ (2:ℝ)^(guideRank T)*W ∧
  ∀ a b, BandDuration t₀ a b α → ∀ z, ∃ k, GuideSchedule a b r k ∧ 2*k ≤ guideCap T ∧
    D*Q₀ ≤ Q*k ∧
    BandProgram ν a b z (D₄*W₀) (J*W₀) (L₀*W₀/t₀) r P Q (M*Q₀)
      (H*Q₀) (D*Q₀) (δ*(t₀:ℝ)) (η*W₀) (ε*Q₀) p₀ (guideCap T) k

theorem NestedUnits.ready (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (hp : ParentBudget J L₀ M Λ H D δ η ε)
    (hc : DepthConditions T P₀ M₀ α D₄ J L₀ Λ D δ η ε)
    (ha : ∀ (a b : ℚ) (k : ℕ) (z : BraidSpace),
      TubeUnits r W Q P₀ (100*P₀) (J*W₀) → GuideSchedule a b r k →
      TuningBudget r W Q (J*W₀) (L₀*W₀/(t₀:ℝ)) (M*Q₀) (Λ*Q₀) (H*Q₀) (D*Q₀)
        (δ*(t₀:ℝ)) (η*W₀) (ε*Q₀) k →
      5*M₀*Q ≤ ε*Q₀/2 → 5*M₀*Q ≤ Λ*Q₀ → 2*k ≤ guideCap T →
      100*P₀ ≤ (2:ℝ)^(guideRank T) →
      BandProgram ν a b z (D₄*W₀) (J*W₀) (L₀*W₀/t₀) r P₀ Q (M*Q₀)
        (H*Q₀) (D*Q₀) (δ*(t₀:ℝ)) (η*W₀) (ε*Q₀) p₀ (guideCap T) k) :
    NestedProgram ν t₀ r W₀ Q₀ W Q T P₀ α D₄ J L₀ M H D δ η ε p₀ := by
  have hc₀ := hc
  obtain ⟨_,hp',hm,ht,hb,hj,_,_,hd,_,hε,hΛ,hr⟩ := hc₀
  refine ⟨h.ball hb,?_⟩
  intro a b hα z
  obtain ⟨k,hs⟩ := h.schedule ht hα
  have hn := h.cap hα hs
  refine ⟨k,hs,hn,h.saving hα hs hd,
    ha a b k z (h.tube hp' hj) hs (h.tuning hp hc hα hs) ?_ ?_ hn hr⟩
  · have hq := h.2.2.2.2.2.1
    have hh := h.2.2.2.2.2.2.2.2.2.2.2.2.1
    linarith only [mul_le_mul_of_nonneg_right hε hq.le,mul_le_mul_of_nonneg_left hh hm]
  have hq := h.2.2.2.2.2.1
  have hh := h.2.2.2.2.2.2.2.2.2.2.2.2.1
  linarith only [mul_le_mul_of_nonneg_right hΛ hq.le,mul_le_mul_of_nonneg_left hh hm]

end FPP3
