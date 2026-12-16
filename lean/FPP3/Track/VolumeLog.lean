module

public import FPP3.Track.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Absorbing the volume of the error event
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem track_log_blocks (hm : M = 2^(1099*n/50)) (hn : (n:ℝ) ≤ v) :
    Real.log (M:ℝ) ≤ 22*v := by
  rw [hm,Nat.cast_pow,Nat.cast_ofNat,Real.log_pow]
  have he : Real.log 2 ≤ 1 := by linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]
  have hi : ((1099*n/50:ℕ):ℝ) ≤ 22*(n:ℝ) := by
    exact_mod_cast (show 1099*n/50 ≤ 22*n by omega)
  exact (mul_le_of_le_one_right (by positivity) he).trans (hi.trans (by linarith))

theorem track_log_volume (hc : 1 ≤ C) (hv : 10000*C ≤ v)
    (hw : (W:ℝ) = v^8) (hm : M = 2^(1099*n/50)) (hn : (n:ℝ) ≤ v) :
    Real.log (((M:ℝ)+1)^2 * (C*((W:ℝ)^2*(M:ℝ))^32) * (2*(M:ℝ))) ≤ v^2/C := by
  have hp : 0 < v := by linarith
  have hc' : 0 < C := by linarith
  have hm₀ : 1 ≤ (M:ℝ) := by
    rw [hm,Nat.cast_pow]
    exact one_le_pow₀ (by norm_num)
  have hm' : 0 < (M:ℝ) := by linarith
  have h₀ : Real.log 2 ≤ 1 := by linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]
  have h₁ := track_log_blocks hm hn
  have h₂ : Real.log ((M:ℝ)+1) ≤ 1 + 22*v := by
    refine (Real.log_le_log (by positivity) (add_one_le_two_mul hm₀)).trans ?_
    rw [Real.log_mul (by norm_num) hm'.ne']
    exact add_le_add h₀ h₁
  have h₃ : Real.log C ≤ v := by linarith [Real.log_le_sub_one_of_pos hc']
  have h₄ : Real.log v ≤ v := by linarith [Real.log_le_sub_one_of_pos hp]
  have h₅ : 10000*v ≤ v^2/C := by
    rw [le_div_iff₀ hc']
    linarith only [mul_le_mul_of_nonneg_left hv hp.le]
  rw [hw]
  repeat rw [Real.log_mul (by positivity) (by positivity)]
  repeat rw [Real.log_pow]
  rw [Real.log_mul (by positivity) (by positivity),Real.log_pow,Real.log_pow]
  push_cast
  linarith only [h₀,h₁,h₂,h₃,h₄,h₅,hv,hc]

end FPP3
