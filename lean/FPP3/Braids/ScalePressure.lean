module

public import FPP3.Braids.ScaleJump
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The limit retains pressure and zero-chord rigidity
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {F G : RationalField → ℝ}

theorem ScaleLimit.pressure (h : ScaleLimit ρ μₙ μ) : RationalPressure μ := by
  intro i r R hr hR
  obtain ⟨M,hs,hh⟩ := scale_jump_bound h.1 h.2.1 i hr hR
  have he (k : BraidLabel) := h.jump_mean i hr hR k
  have hf (n : ℕ) (k : BraidLabel) : jumpMean (μₙ n) i r R k ≤ M k :=
    (hh _ (h.2.2.1 n) k).2
  have hm (k : BraidLabel) : jumpMean μ i r R k ≤ M k :=
    le_of_tendsto (he k).2 (Eventually.of_forall fun n => hf n k)
  refine ⟨fun k => (he k).1,Summable.of_nonneg_of_le (jumpMean_nonneg μ i r R) hm hs,?_⟩
  have hg : Tendsto (fun n => ∑' k, jumpMean (μₙ n) i r R k) atTop
      (𝓝 (∑' k, jumpMean μ i r R k)) := by
    refine tendsto_tsum_of_dominated_convergence hs (fun k => (he k).2)
      (Eventually.of_forall fun n k => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (jumpMean_nonneg _ _ _ _ _)]
    exact hf n k
  exact ge_of_tendsto hg (Eventually.of_forall fun n =>
    ((h.2.2.1 n).2.2.2.2.1 i r R hr hR).2.2)

theorem ScaleLimit.composition (h : ScaleLimit ρ μₙ μ) : CompositionLaw μ :=
  ⟨h.regular.mono (fun _ hX => hX.1),h.stationary,h.shear,h.independent,h.pressure⟩

end FPP3
