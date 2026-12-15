module

public import FPP3.Braids.TailAdjustment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The full unit-interval step tail in all rescaled models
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

theorem medium_cell_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) (hs : 1/2 ≤ stepSize i)
    (ht : stepSize i ≤ 1) (hK : CellBound ν i 1 1 K)
    (p q : BraidSpace) (hv : 0 ≤ v) :
    (ν : Measure RationalField).real {X | 600*dyadicSeries ρ*(stepSize i)^ρ*(1+v) <
      cellMaximum i p q (scaleRadius (stepSize i) ρ) X} ≤ K*exp (-v) := by
  have hi := stepSize_pos i
  have h₁ := dyadicSeries_one hρ
  have h₂ : 1/2 ≤ (stepSize i)^ρ :=
    hs.trans ((Real.rpow_one _).symm.trans_le
      (Real.rpow_le_rpow_of_exponent_ge hi ht hr))
  have h₃ : v ≤ 600*dyadicSeries ρ*(stepSize i)^ρ*(1+v) := by
    have hu := mul_le_mul (show 2 ≤ 600 * dyadicSeries ρ by linarith) h₂
      (by norm_num) (by linarith)
    exact (le_add_of_nonneg_left zero_le_one).trans
      (le_mul_of_one_le_left (by positivity) (by linarith only [hu]))
  have h₄ : scaleRadius (stepSize i) ρ ≤ 1 :=
    Real.rpow_le_one hi.le ht (by positivity)
  have he := hK p q
  change IntegralBound (ν : Measure RationalField) (fun X => exp (1 * cellMaximum i p q 1 X)) K at he
  simp only [one_mul] at he
  refine (measureReal_mono ?_).trans (tail_of_exponential he v)
  intro X hx
  refine (h₃.trans (le_of_lt hx)).trans ?_
  exact cellMaximum_le (scaleRadius_pos hi ρ).le
    (fun _ _ hp hq => le_cellMaximum _ _ (hp.trans h₄) (hq.trans h₄))

theorem uniform_step_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      StepTail ν ρ ((1+ρ)/2) C := by
  obtain ⟨K,hK,hh⟩ := uniform_cell_moment hρ hr (by norm_num : (0:ℝ) < 1/2)
    zero_lt_one zero_lt_one zero_le_one
  let D := max 20004 K
  have hd : 1 ≤ D := hK.trans (le_max_right _ _)
  have he := log_nonneg hd
  have hu := zero_lt_one.trans_le (dyadicSeries_one hρ)
  refine ⟨(4+2*log D)*(600*dyadicSeries ρ),by positivity,?_⟩
  intro ν hν i hi p q v _
  have hs := stepSize_pos i
  rw [mul_assoc (4+2*log D)]
  refine normalize_tail (by positivity) hd (fun t ht => ?_) v
  rcases le_total (stepSize i) (1/2) with h | h
  · exact (scaled_cell_tail hν hρ hr ht h p q).trans
      (mul_le_mul_of_nonneg_right (le_max_left _ _) (exp_pos _).le)
  exact (medium_cell_tail hρ hr h hi (hh _ hν i ⟨h,hi⟩) p q ht).trans
    (mul_le_mul_of_nonneg_right (le_max_right _ _) (exp_pos _).le)

end FPP3
