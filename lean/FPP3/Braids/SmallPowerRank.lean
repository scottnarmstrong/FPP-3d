module

public import FPP3.Braids.HolderBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dyadic spatial ranks bounded by a hundredth power
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}


theorem power_radius_rank (hR : 1 ≤ R) :
    ∃ m : ℕ, R ≤ (2:ℝ)^m ∧ (m:ℝ) ≤ 200 * R^((1:ℝ)/100) := by
  let v := R^((1:ℝ)/100)
  let k := ⌈v⌉₊
  have hp := zero_le_one.trans hR
  have hv : 1 ≤ v := Real.one_le_rpow hR (by norm_num)
  have he : v ≤ (2:ℝ)^k := by
    refine (Nat.le_ceil v).trans ?_
    have hh := one_add_mul_le_pow (by norm_num : (-2:ℝ) ≤ 1) k
    rw [one_add_one_eq_two,mul_one] at hh
    exact (le_add_of_nonneg_left zero_le_one).trans hh
  refine ⟨k*100,?_,?_⟩
  · have hh := pow_le_pow_left₀ (zero_le_one.trans hv) he 100
    rw [pow_mul]
    refine le_trans (b:=v^(100:ℕ)) ?_ hh
    unfold v
    rw [← Real.rpow_mul_natCast hp,show (1:ℝ)/100*((100:ℕ):ℝ)=1 by norm_num,
      Real.rpow_one]
  have hk : (k:ℝ) ≤ v+1 := (Nat.ceil_lt_add_one (zero_le_one.trans hv)).le
  change ((k*100:ℕ):ℝ) ≤ 200*v
  push_cast
  linarith only [hk,hv]

noncomputable def shellCoefficient (C : ℝ) :=
  interpolationFactor ((1:ℝ)/5) C * 6500 * dyadicSeries ((1:ℝ)/10) * 2^((1:ℝ)/10)

theorem shellCoefficient_nonneg (hC : 0 ≤ C) : 0 ≤ shellCoefficient C := by
  have hh := interpolationFactor_nonneg (by norm_num : (0:ℝ) < 1/5) hC
  have ht := zero_le_one.trans (dyadicSeries_one (by norm_num : (0:ℝ) < 1/10))
  unfold shellCoefficient
  positivity

theorem shell_holder_factor (hC : 0 ≤ C) (hv : 1 ≤ v) (hR : 1 ≤ R) (hu : 0 ≤ u) :
    holderFactor ((1:ℝ)/5) C (200 * R^((1:ℝ)/100)) v * (2*u)^(((1:ℝ)/5)/2)
      ≤ shellCoefficient C * v * R^((1:ℝ)/100) * u^((1:ℝ)/10) := by
  have hL := Real.one_le_rpow hR (by norm_num : (0:ℝ) ≤ 1/100)
  have ha := zero_le_one.trans hL
  have hVL := mul_le_mul_of_nonneg_left hL (zero_le_one.trans hv)
  have hLV := mul_le_mul_of_nonneg_right hv ha
  have he : v+32+32*(200*R^((1:ℝ)/100)) ≤ 6500*v*R^((1:ℝ)/100) := by
    linarith only [hL,hVL,hLV]
  have hh := interpolationFactor_nonneg (by norm_num : (0:ℝ) < 1/5) hC
  have ht := zero_le_one.trans (dyadicSeries_one (by norm_num : (0:ℝ) < 1/10))
  rw [holderFactor,show ((1:ℝ)/5)/2 = 1/10 by norm_num,Real.mul_rpow (by norm_num) hu]
  refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left he hh) ht) (by positivity)).trans_eq ?_
  unfold shellCoefficient
  ring

end FPP3
