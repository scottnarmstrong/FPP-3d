module

public import FPP3.Prism.WeightedExposure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integration and polynomial growth of the exposure series
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {D : ℕ → ℝ} {M : ℝ}

theorem weightedExposure_integral {D : Ω → ℕ → ℝ} (hm : ∀ l, Measurable (fun x => D x l))
    (hD : ∀ x l, 0 ≤ D x l ∧ D x l ≤ M) :
    (∫ x, weightedExposure (D x) ∂P) =
      weightedExposure (fun l => ∫ x, D x l ∂P) := by
  let G := fun l (x : Ω) => ((15/16:ℝ)^l)*D x (l+1)
  have hi (l) : Integrable (fun x => D x l) P := by
    refine Integrable.of_bound (hm l).aestronglyMeasurable M (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (hD x l).1]
    exact (hD x l).2
  have hj (l) : Integrable (G l) P := (hi _).const_mul _
  have hh (l) : (∫ x, ‖G l x‖ ∂P) ≤ ((15/16:ℝ)^l) * M := by
    have hu := integral_mono (hj l).norm (integrable_const (((15/16:ℝ)^l) * M)) fun x => by
      have ht := (hD x (l+1)).1
      unfold G
      rw [Real.norm_eq_abs,abs_of_nonneg (by positivity)]
      exact mul_le_mul_of_nonneg_left (hD x (l+1)).2 (by positivity)
    simpa only [integral_const,probReal_univ,one_smul] using hu
  have hs : Summable (fun l => ∫ x, ‖G l x‖ ∂P) :=
    Summable.of_nonneg_of_le (fun _ => integral_nonneg fun _ => norm_nonneg _) hh
      ((summable_geometric_of_lt_one (show (0:ℝ) ≤ 15/16 by norm_num) (by norm_num)).mul_right M)
  have he : Integrable (fun x => (∑' l, ((15/16:ℝ)^l)*D x (l+1))) P := by
    have hu := (integrable_weightedExposure (P := P) hm hD).sub (hi 0)
    simpa only [Pi.sub_def,weightedExposure,add_sub_cancel_left] using hu
  unfold weightedExposure
  rw [integral_add (hi 0) he]
  have hx := integral_tsum_of_summable_integral_norm hj hs
  simp only [G,integral_const_mul] at hx
  rw [hx]

theorem exposure_polynomial_step {x : ℝ} (hx : 0 ≤ x) :
    (x+2)^2 ≤ 32*((x+66)^2-(15/16)*(x+67)^2) := by
  nlinarith only [sq_nonneg x,hx]

theorem exposure_polynomial_sum (m N : ℕ) :
    (∑ l ∈ Finset.range N, ((15/16:ℝ)^l)*((m:ℝ)+l+2)^2) ≤ 32*((m:ℝ)+66)^2 := by
  let Y := fun l : ℕ => ((15/16:ℝ)^l)*((m:ℝ)+l+66)^2
  have hh (l : ℕ) (_ : l ∈ Finset.range N) :
      ((15/16:ℝ)^l)*((m:ℝ)+l+2)^2 ≤ 32*(Y l-Y (l+1)) := by
    have he := mul_le_mul_of_nonneg_left (exposure_polynomial_step
      (show 0 ≤ (m:ℝ)+l by positivity)) (show 0 ≤ ((15/16:ℝ)^l) by positivity)
    unfold Y
    rw [pow_succ (15/16:ℝ) l]
    push_cast
    linarith only [he]
  refine (Finset.sum_le_sum hh).trans ?_
  rw [← Finset.mul_sum,Finset.sum_range_sub']
  refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
  exact (sub_le_self _ (show 0 ≤ Y N by unfold Y; positivity)).trans_eq (by simp [Y])

theorem weightedExposure_polynomial {m : ℕ} (hM : 0 ≤ M) (hD : ∀ l, 0 ≤ D l)
    (hu : ∀ l, D l ≤ M * ((m:ℝ)+l+1)^2) :
    weightedExposure D ≤ 140000 * M * ((m:ℝ)+1)^2 := by
  have hh : (∑' l, ((15/16:ℝ)^l)*D (l+1)) ≤ M * (32*((m:ℝ)+66)^2) := by
    refine Real.tsum_le_of_sum_range_le (fun _ => mul_nonneg (by positivity) (hD _)) fun N => ?_
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (exposure_polynomial_sum m N) hM)
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun l _ => ?_
    have he := hu (l+1)
    push_cast at he
    exact (mul_le_mul_of_nonneg_left he (by positivity)).trans_eq (by ring)
  have hi := hu 0
  simp only [Nat.cast_zero,add_zero] at hi
  unfold weightedExposure
  refine (add_le_add hi hh).trans ?_
  have he : ((m:ℝ)+1)^2+32*((m:ℝ)+66)^2 ≤ 140000*((m:ℝ)+1)^2 := by
    nlinarith only [sq_nonneg (m:ℝ),Nat.cast_nonneg (α := ℝ) m]
  linarith only [mul_le_mul_of_nonneg_left he hM]

end FPP3
