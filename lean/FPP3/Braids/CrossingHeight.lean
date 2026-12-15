module

public import FPP3.Braids.SubrecordCrossing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a short duration to attain a large negative cost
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
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}

noncomputable def targetDuration (K H : ℝ) : ℝ := ((K/4)/H)^3

theorem targetDuration_pos (hK : 0 < K) (hH : 0 < H) : 0 < targetDuration K H := by
  unfold targetDuration
  positivity

theorem targetDuration_tendsto (K : ℝ) :
    Tendsto (targetDuration K) atTop (𝓝 0) := by
  change Tendsto (fun H : ℝ => ((K/4)/H)^3) atTop (𝓝 0)
  simpa only [id_eq,zero_pow (by decide : (3:ℕ) ≠ 0)] using
    (tendsto_const_nhds.div_atTop (a := K/4) tendsto_id).pow 3

theorem targetDuration_cost (hK : 0 < K) (hH : 0 < H) (hC : C ≤ H)
    (ht : 0 < t) (hd : t ≤ targetDuration K H) :
    -K*t^((2:ℝ)/3) ≤ -(2*(H+C))*t := by
  have he := Real.rpow_le_rpow ht.le hd (show 0 ≤ ((3:ℝ)⁻¹) by positivity)
  rw [targetDuration,← Real.rpow_natCast] at he
  push_cast at he
  rw [Real.rpow_rpow_inv (by positivity) (by norm_num)] at he
  have hm := (le_div_iff₀ hH).mp he
  have hu := mul_le_mul_of_nonneg_right hm (by positivity : 0 ≤ t^((2:ℝ)/3))
  rw [mul_right_comm,← Real.rpow_add ht,
    show (3:ℝ)⁻¹+2/3 = 1 by norm_num,Real.rpow_one] at hu
  linarith only [hu,mul_le_mul_of_nonneg_right hC ht.le]

theorem targetDuration_count (hK : 0 < K) (hH : 0 < H)
    (hD : 0 < D) (h : (targetDuration K H)^γ/D ≤ t)
    (hn : (n:ℝ) ≤ 1/t) :
    (n:ℝ) ≤ (D / (K/4)^(3*γ)) * H^(3*γ) := by
  refine hn.trans ((one_div_le_one_div_of_le (by have := targetDuration_pos hK hH; positivity) h).trans_eq ?_)
  rw [targetDuration,← Real.rpow_natCast,← Real.rpow_mul (by positivity)]
  push_cast
  rw [Real.div_rpow (by positivity) hH.le]
  field_simp

end FPP3
