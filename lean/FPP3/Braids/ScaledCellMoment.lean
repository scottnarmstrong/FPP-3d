module

public import FPP3.Braids.TailMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Initial exponential moment on a prescribed small range of durations
-/

@[expose] public section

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

noncomputable def expCell (i : RationalStep) (p q : BraidSpace) (r R : ℝ)
    (X : RationalField) : ℝ := exp (R * cellMaximum i p q r X)

theorem expCell_continuous (i : RationalStep) (p q : BraidSpace) (r R : ℝ) :
    Continuous (expCell i p q r R) :=
  (continuous_const.mul (cellMaximum_continuous i p q r)).rexp

theorem expCell_nonneg (i : RationalStep) (p q : BraidSpace) (r R : ℝ) (X : RationalField) :
    0 ≤ expCell i p q r R X := (exp_pos _).le

theorem expCell_mono (i : RationalStep) (p q : BraidSpace) (hr : 0 ≤ r) (ht : r ≤ t)
    (hR : 0 ≤ R) (hH : R ≤ H) (X : RationalField) :
    expCell i p q r R X ≤ expCell i p q t H X := by
  apply exp_le_exp.mpr
  have he : cellMaximum i p q r X ≤ cellMaximum i p q t X :=
    cellMaximum_le hr fun _ _ hx hy => le_cellMaximum _ _ (hx.trans ht) (hy.trans ht)
  exact mul_le_mul hH he (cellMaximum_nonneg i p q hr X) (hR.trans hH)

def CellBound (ν : ProbabilityMeasure RationalField) (i : RationalStep) (r R K : ℝ) : Prop :=
  ∀ p q, IntegralBound (ν : Measure RationalField) (expCell i p q r R) K

theorem short_cell_bound (h : ScaledModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1) (hR : 0 < R)
    (hi : stepSize i ≤ 1/2) (hs : 0 < r) (ht : r ≤ scaleRadius (stepSize i) ρ)
    (he : R * (2*(600*dyadicSeries ρ*(stepSize i)^ρ)) ≤ 1) :
    CellBound ν i r R (tailMoment 20004) := by
  intro p q
  have h₁ := zero_lt_one.trans_le (dyadicSeries_one hρ)
  have h₂ := stepSize_pos i
  have hK : 0 < 600*dyadicSeries ρ*(stepSize i)^ρ := by positivity
  have hh := tail_moment hK (by norm_num : (1:ℝ) ≤ 20004)
    (cellMaximum_continuous i p q (scaleRadius (stepSize i) ρ)).measurable
    (fun _ hv => scaled_cell_tail h hρ hr hv hi p q)
  refine hh.mono (expCell_continuous _ _ _ _ _).measurable
    (expCell_nonneg _ _ _ _ _) (ae_of_all _ fun X => ?_)
  have hu := (le_div_iff₀ (by positivity)).mpr he
  refine (expCell_mono i p q hs.le ht hR.le hu X).trans_eq ?_
  unfold expCell
  rw [one_div,← div_eq_inv_mul]

end FPP3
