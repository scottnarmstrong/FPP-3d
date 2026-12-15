module

public import FPP3.Braids.ScaleMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform Gaussian summability of the jump weights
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
open IsotropicVariance.Paper

theorem cell_jump_bound (hr : 0 < r) (hR : 0 < R) (h : CellBound ν i r R K)
    (k : BraidLabel) :
    IntegralBound (ν : Measure RationalField) (jumpReward i r R k)
      ((exp (R * (2*r^2/stepSize i)) * exp (-(R*midpointPenalty r (stepSize i)) *
        zNorm k^2))*K) := by
  refine ((h 0 (labelPosition r k)).mul_left
      (mul_nonneg (exp_pos _).le (exp_pos _).le)).mono
    (jumpReward_continuous i hr.le R k).measurable (fun X => (jumpReward_pos _ _ _ _ X).le)
    (ae_of_all _ fun X => ?_)
  obtain ⟨x,y,hxy,he⟩ := jumpMinimum_attained i hr.le k X
  have hx := labelCube_radius hr.le hxy.1
  have hy := labelCube_radius hr.le hxy.2
  rw [labelPosition_zero] at hx
  have hk := midpoint_penalty hr.le (stepSize_pos i) le_rfl hx hy
  have hh := (abs_le.mp (le_cellMaximum i X hx hy)).1
  change -cellMaximum i 0 (labelPosition r k) r X ≤ X i (x,y) - kinetic (stepSize i) x y at hh
  dsimp only
  rw [jumpReward,he,expCell,← exp_add,← exp_add,exp_le_exp]
  linarith only [mul_le_mul_of_nonneg_left hk hR.le,mul_le_mul_of_nonneg_left hh hR.le]

theorem scale_jump_bound (hρ : 0 < ρ) (hr' : ρ ≤ 1) (i : RationalStep)
    (hr : 0 < r) (hR : 0 < R) :
    ∃ M : BraidLabel → ℝ, Summable M ∧ ∀ ν : ProbabilityMeasure RationalField,
      ScaledModel ν ρ → ∀ k, IntegralBound (ν : Measure RationalField) (jumpReward i r R k) (M k) := by
  have hi := stepSize_pos i
  obtain ⟨K,_,hk⟩ := uniform_cell_moment hρ hr' hi hi hR hr.le
  have hc : 0 < R*midpointPenalty r (stepSize i) := by unfold midpointPenalty; positivity
  exact ⟨_,((label_gaussian_summable hc).mul_left (exp (R * (2*r^2/stepSize i)))).mul_right K,
    fun ν hν k => cell_jump_bound hr hR (hk ν hν i ⟨le_rfl,le_rfl⟩) k⟩

theorem ScaleLimit.jump_mean (h : ScaleLimit ρ μₙ μ) (i : RationalStep) (hr : 0 < r)
    (hR : 0 < R) (k : BraidLabel) :
    Integrable (jumpReward i r R k) (μ : Measure RationalField) ∧
      Tendsto (fun n => jumpMean (μₙ n) i r R k) atTop (𝓝 (jumpMean μ i r R k)) := by
  obtain ⟨M,_,hh⟩ := scale_jump_bound h.1 h.2.1 i hr (show 0 < 2*R by positivity)
  exact h.mean (jumpReward_continuous i hr.le R k) (fun X => (jumpReward_pos _ _ _ _ X).le)
    (jumpReward_continuous i hr.le (2*R) k) (fun X => (jumpReward_sq i r R k X).le)
    (fun n => hh _ (h.2.2.1 n) k)

end FPP3
