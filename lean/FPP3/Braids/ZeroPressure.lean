module

public import FPP3.Braids.CriticalLimit
public import FPP3.Braids.TestCovariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Zero-temperature pressure for nonnegative slices
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ}
variable {k' : BraidLabel}

def zeroJump (i : RationalStep) (r : ℝ) (k : BraidLabel) : Set RationalField :=
  {X | jumpMinimum i r k X = 0}

theorem zeroJump_measurable (i : RationalStep) (hr : 0 ≤ r) (k : BraidLabel) :
    MeasurableSet (zeroJump i r k) :=
  (isClosed_eq (jumpMinimum_continuous i hr k) continuous_const).measurableSet

theorem jumpMinimum_nonneg (hr : 0 ≤ r) (h : ∀ z, 0 ≤ X i z) (k : BraidLabel) :
    0 ≤ jumpMinimum i r k X := by
  obtain ⟨x,y,_,he⟩ := jumpMinimum_attained i hr k X
  rw [he]
  exact h _

theorem jumpReward_decreases (h : 0 ≤ jumpMinimum i r k' X) (hR : 1 ≤ R) :
    jumpReward i r R k' X ≤ jumpReward i r 1 k' X :=
  Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg hR) h)

theorem jumpReward_zero_limit (h : 0 ≤ jumpMinimum i r k' X) :
    Tendsto (fun n : ℕ => jumpReward i r ((n:ℝ)+1) k' X) atTop
      (𝓝 (eventTest (zeroJump i r k') X)) := by
  rcases h.eq_or_lt with he | hp
  · rw [eventTest_mem (show X ∈ zeroJump i r k' from he.symm)]
    simpa only [jumpReward,← he,mul_zero,Real.exp_zero] using
      (tendsto_const_nhds : Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1))
  rw [eventTest_notMem (show X ∉ zeroJump i r k' from hp.ne')]
  have ht := tendsto_atTop_add_const_right atTop (1:ℝ) (tendsto_natCast_atTop_atTop (R := ℝ))
  have hh := Real.tendsto_exp_neg_atTop_nhds_zero.comp (ht.atTop_mul_const hp)
  simpa only [jumpReward,Function.comp_def,neg_mul] using hh


theorem jumpMean_zero_limit (hp : RationalPressure ν) (hr : 0 < r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), ∀ z, 0 ≤ X i z) (k : BraidLabel) :
    Tendsto (fun n : ℕ => jumpMean ν i r ((n:ℝ)+1) k) atTop
      (𝓝 ((ν : Measure RationalField).real (zeroJump i r k))) := by
  rw [← eventTest_integral _ (zeroJump_measurable i hr.le k)]
  refine tendsto_integral_of_dominated_convergence (μ := (ν : Measure RationalField))
    (F := fun n : ℕ => jumpReward i r ((n:ℝ)+1) k)
    (f := eventTest (zeroJump i r k)) (jumpReward i r 1 k)
    (fun n => ((hp i r _ hr (by positivity : 0 < (n:ℝ)+1)).1 k).aestronglyMeasurable)
    ((hp i r 1 hr zero_lt_one).1 k) ?_ ?_
  · intro n
    filter_upwards [h] with X hX
    rw [Real.norm_eq_abs,abs_of_pos (jumpReward_pos _ _ _ _ _)]
    exact jumpReward_decreases (jumpMinimum_nonneg hr.le hX k)
      (le_add_of_nonneg_left (Nat.cast_nonneg _))
  · exact h.mono fun _ hX => jumpReward_zero_limit (jumpMinimum_nonneg hr.le hX k)

theorem jumpMean_decreases (hp : RationalPressure ν) (hr : 0 < r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), ∀ z, 0 ≤ X i z) (hR : 1 ≤ R) (k : BraidLabel) :
    jumpMean ν i r R k ≤ jumpMean ν i r 1 k :=
  integral_mono_ae ((hp i r R hr (zero_lt_one.trans_le hR)).1 k)
    ((hp i r 1 hr zero_lt_one).1 k)
    (h.mono fun _ hX => jumpReward_decreases (jumpMinimum_nonneg hr.le hX k) hR)

theorem zero_pressure (hp : RationalPressure ν) (hr : 0 < r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), ∀ z, 0 ≤ X i z) :
    1 ≤ ∑' k, (ν : Measure RationalField).real (zeroJump i r k) := by
  have hh : Tendsto (fun n : ℕ => ∑' k, jumpMean ν i r ((n:ℝ)+1) k) atTop
      (𝓝 (∑' k, (ν : Measure RationalField).real (zeroJump i r k))) := by
    refine tendsto_tsum_of_dominated_convergence (hp i r 1 hr zero_lt_one).2.1
      (jumpMean_zero_limit hp hr h) (Eventually.of_forall fun n k => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (jumpMean_nonneg _ _ _ _ _)]
    exact jumpMean_decreases hp hr h (le_add_of_nonneg_left (Nat.cast_nonneg _)) k
  exact ge_of_tendsto hh (Eventually.of_forall fun n =>
    (hp i r _ hr (by positivity : 0 < (n:ℝ)+1)).2.2)

end FPP3
