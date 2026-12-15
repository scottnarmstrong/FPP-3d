module

public import FPP3.Braids.PositiveReward
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The pressure would vanish under a strictly positive correction
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem positive_jump_mean (hp : RationalPressure ν) (hR : 1 ≤ R) (k : BraidLabel)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), ∀ z, c ≤ rationalCorrection i X z) :
    jumpMean ν i √(stepSize i) R k ≤ exp (2 - c * R) * exp (-(1/4) * zNorm k ^ 2) := by
  have hi := (hp i _ _ (Real.sqrt_pos.mpr (stepSize_pos i)) (zero_lt_one.trans_le hR)).1 k
  have hh := integral_mono_ae hi (integrable_const (exp (2 - c * R) * exp (-(1/4) * zNorm k ^ 2)))
    (h.mono fun _ hX => positive_jump_reward hR k hX)
  rwa [integral_const,probReal_univ,one_smul] at hh

theorem positive_pressure (hp : RationalPressure ν) (hR : 1 ≤ R)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), ∀ z, c ≤ rationalCorrection i X z) :
    1 ≤ exp (2 - c * R) * (∑' (k : BraidLabel), exp (-(1/4) * zNorm k ^ 2)) := by
  obtain ⟨_,hs,hh⟩ := hp i _ _ (Real.sqrt_pos.mpr (stepSize_pos i)) (zero_lt_one.trans_le hR)
  rw [← tsum_mul_left]
  exact hh.trans (hs.tsum_le_tsum (fun k => positive_jump_mean hp hR k h)
    ((label_gaussian_summable (by norm_num : (0:ℝ) < 1/4)).mul_left _))

end FPP3
