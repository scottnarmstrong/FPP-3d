module

public import FPP3.Track.VolumeLog
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Failure probability below the inverse number of blocks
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

theorem track_tail_volume (hc : 1 ≤ C) (hv : 10000*C ≤ v)
    (hw : (W:ℝ) = v^8) (hm : M = 2^(1099*n/50)) (hn : (n:ℝ) ≤ v) :
    ((M:ℝ)+1)^2 * (C*((W:ℝ)^2*(M:ℝ))^32 * exp (-(v^2/C))) ≤ (2*(M:ℝ))⁻¹ := by
  have hp : 0 < v := by linarith
  have hc' : 0 < C := by linarith
  have hm' : 0 < (M:ℝ) := by rw [hm]; positivity
  have hw' : 0 < (W:ℝ) := by rw [hw]; positivity
  have he := (Real.log_le_iff_le_exp (by positivity)).mp (track_log_volume hc hv hw hm hn)
  rw [← mul_assoc,Real.exp_neg,← div_eq_mul_inv]
  rw [div_le_iff₀ (by positivity),le_inv_mul_iff₀ (by positivity)]
  simpa only [mul_comm (2*(M:ℝ))] using he

theorem track_root_exists (hc : 1 ≤ C) (hH : 1 ≤ H)
    (hw : (10000*C)^8*(H+(n:ℝ))^8 ≤ (W:ℝ)) :
    ∃ v : ℝ, 10000*C ≤ v ∧ (n:ℝ) ≤ v ∧ H ≤ v ∧ (W:ℝ) = v^8 := by
  have hc' : 0 < C := by linarith
  have hh : 0 < H := by linarith
  have hw' : 0 < (W:ℝ) := lt_of_lt_of_le (by positivity) hw
  let v := (W:ℝ)^((1:ℝ)/8)
  have he : (W:ℝ) = v^8 := by
    unfold v
    rw [← Real.rpow_mul_natCast hw'.le]
    norm_num
  have hv : 10000*C*(H+(n:ℝ)) ≤ v := by
    rw [← mul_pow,he] at hw
    exact le_of_pow_le_pow_left₀ (by decide : 8 ≠ 0) (by unfold v; positivity) hw
  have h₀ : 10000*C ≤ v :=
    (le_mul_of_one_le_right (by positivity)
      (by linarith [Nat.cast_nonneg (α := ℝ) n] : 1 ≤ H+(n:ℝ))).trans hv
  have h₁ : H + (n:ℝ) ≤ v :=
    (le_mul_of_one_le_left (by positivity)
      (by linarith : 1 ≤ 10000*C)).trans hv
  exact ⟨v,h₀,by linarith,by linarith [Nat.cast_nonneg (α := ℝ) n],he⟩

end FPP3
