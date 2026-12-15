module

public import FPP3.Braids.ScalePressure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Negative unit costs in every limit of near-record laws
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

theorem ScaleLimit.originRay_tendsto (h : ScaleLimit ρ μₙ μ) (i : RationalStep) (hR : 0 < R) :
    Tendsto (fun n => FPP3.originRay (μₙ n) i R) atTop (𝓝 (FPP3.originRay μ i R)) := by
  have hi := stepSize_pos i
  obtain ⟨K,_,hk⟩ := uniform_cell_moment h.1 h.2.1 hi hi
    (by positivity : 0 < 2*R) zero_le_one
  refine (h.mean (origin_exp_continuous i R) (fun _ => (exp_pos _).le)
    (origin_exp_continuous i (2*R)) (fun X => ?_) (K := K) ?_).2
  · rw [pow_two,← exp_add]
    exact (congrArg exp (by ring)).le
  intro n
  exact (hk _ (h.2.2.1 n) i ⟨le_rfl,le_rfl⟩ 0 0).mono
    (origin_exp_continuous i (2*R)).measurable (fun _ => (exp_pos _).le)
    (ae_of_all _ fun X => exp_le_exp.mpr (mul_le_mul_of_nonneg_left
      (origin_le_cellMaximum i zero_le_one X) (by positivity)))

theorem ScaleLimit.negative (h : ScaleLimit ρ μₙ μ)
    (hh : ∀ n : ℕ, 2 ≤ originRay (μₙ n) unitStep 2) :
    ∃ c : ℝ, 0 < c ∧ 0 < (μ : Measure RationalField) (belowOrigin unitStep (-c)) := by
  refine negative_level (fun hn => ?_)
  have hz := nonnegative_origin_zero h.composition hn
  have he := ge_of_tendsto (h.originRay_tendsto unitStep (by norm_num : (0:ℝ)<2))
    (Eventually.of_forall hh)
  have he' : originRay μ unitStep 2 = 1 := by
    unfold FPP3.originRay
    rw [integral_congr_ae (g := fun _ => 1) ?_]
    · simp
    filter_upwards [hz] with X hX
    simp [hX]
  linarith

end FPP3
