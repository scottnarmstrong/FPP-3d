module

public import FPP3.Braids.NestedProgram
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Adjustment over all smaller records of a given depth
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


def InnerProgram (ν : ProbabilityMeasure RationalField) (i j : RationalStep)
    (T P α D₄ J L₀ M H D δ η ε p₀ : ℝ) : Prop :=
  let Q₀ := gaugeEnvelope ν (1/5) (stepSize i)
  let Q := gaugeEnvelope ν (1/10) (stepSize j)
  NestedProgram ν (i.val.2-i.val.1) (j.val.2-j.val.1)
    (√(stepSize i*Q₀)) Q₀ (√(stepSize j*Q)) Q T P α D₄ J L₀ M H D δ η ε p₀

theorem InnerRecord.program (h : InnerRecord ν i j T) (hν : MomentLimit ν)
    (hp : ParentBudget J L₀ M Λ H D δ η ε)
    (hc : DepthConditions T P₀ M₀ α D₄ J L₀ Λ D δ η ε)
    (ha : AdjustmentLaw (1/10) P₀ M₀ p₀ (guideCap T) (guideRank T)) :
    InnerProgram ν i j T P₀ α D₄ J L₀ M H D δ η ε p₀ := by
  apply (h.units hν).ready hp hc
  intro a b k z
  exact ha ν hν j h.2.1 a b k z _ _ _ _ _ _ _ _ _ _

theorem nested_programs (hf : PowerBound f) (hf' : ∀ᶠ t : ℝ in atTop, 1 ≤ f t)
    (hα : 0 < α) (hD : 0 ≤ D₄) (hJ : 0 < J) (hη : 0 < η)
    (hp : ParentBudget J L₀ M Λ H D δ η ε) :
    ∀ᶠ T : ℝ in atTop, ∃ p₀ > 0, ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν (1/5) i → ∃ j, InnerRecord ν i j T ∧
        InnerProgram ν i j T (f T) α D₄ J L₀ M H D δ η ε p₀ := by
  have hg := (powerBound_const (by norm_num : (0:ℝ) ≤ 10)).mul powerBound_id
  obtain ⟨G,hG,h⟩ := conditional_adjustment (by norm_num : (0:ℝ) < 1/10)
    (by norm_num) hf hf' hg guideRank_power
  have hc := depth_conditions hf hf' hG hα hD hJ hp.1 hp.2.1 hp.2.2.2.2.2.1
    hp.2.2.2.2.2.2.2.1 hη hp.2.2.2.2.2.2.2.2.1
  filter_upwards [h,hc,inner_record] with T ht hc hi
  obtain ⟨p,hp',ha⟩ := ht (guideCap T) (guideCap_failure hc.1)
  refine ⟨p,hp',?_⟩
  intro ν hν i hi'
  obtain ⟨j,hj⟩ := hi ν hν i hi'
  exact ⟨j,hj,hj.program hν hp hc ha⟩

end FPP3
