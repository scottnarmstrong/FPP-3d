module

public import FPP3.Prism.NormalCorrelation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A perturbation with quadratic change of residual variance
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

theorem correlation_perturbation_sq (ht' : t < 1) (hh : |h| < 1-t) :
    (h/√(1-t))^2 ≤ 1-t := by
  have ht := sub_pos.mpr ht'
  rw [div_pow,sq_sqrt ht.le,div_le_iff₀ ht,← sq,← sq_abs]
  exact pow_le_pow_left₀ (abs_nonneg _) hh.le 2

theorem correlation_perturbation_scale (ht' : t < 1) (hh : |h| < 1-t) :
    |√(1-t-(h/√(1-t))^2)-√(1-t)| ≤ h^2 / ((1-t)*√(1-t)) := by
  have ht := sub_pos.mpr ht'
  have hu := sub_nonneg.mpr (correlation_perturbation_sq ht' hh)
  have he := sqrt_le_sqrt (sub_le_self (1-t) (sq_nonneg (h/√(1-t))))
  rw [abs_of_nonpos (sub_nonpos.mpr he),neg_sub,show h^2 / ((1-t)*√(1-t)) = h^2 / (1-t) / √(1-t) by field_simp]
  have ha := sq_sqrt hu
  have hz : (h/√(1-t))^2 = h^2/(1-t) := by rw [div_pow,sq_sqrt ht.le]
  rw [le_div_iff₀ (by positivity)]
  linarith only [ha,hz,sq_sqrt ht.le,mul_le_mul_of_nonneg_left he
    (sqrt_nonneg (1-t-(h/√(1-t))^2))]

theorem normalCorrelation_perturb (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R)
    (ht : 0 ≤ t) (ht' : t < 1) (hh : |h| < 1-t) :
    normalCorrelation q F (t+h) = ∫ z, q (mixNormals (√t) (√(1-t)) z.1 z.2) *
      (∫ v, F (√t • z.1 + (h/√(1-t)) • z.2 + √(1-t-(h/√(1-t))^2) • v) ∂normalVector ι) ∂normalPairLaw ι := by
  have hu := sub_pos.mpr ht'
  refine normalCorrelation_three hq hb hf hr ?_ ?_ ?_ ?_
  · rw [sq_sqrt ht,sq_sqrt hu.le]
    ring
  · rw [sq_sqrt ht,sq_sqrt (sub_nonneg.mpr (correlation_perturbation_sq ht' hh))]
    ring
  · rw [sq_sqrt ht,mul_div_cancel₀ _ (by positivity)]
  have he : |t+h| < 1 := (abs_add_le t h).trans_lt (by rw [abs_of_nonneg ht]; linarith only [hh])
  rw [← sq_abs]
  exact (pow_le_of_le_one (abs_nonneg _) he.le (by decide : 2 ≠ 0)).trans_lt he

theorem normalCorrelation_center (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R)
    (ht : 0 ≤ t) (ht' : t < 1) :
    normalCorrelation q F t =
      ∫ z, q (mixNormals (√t) (√(1-t)) z.1 z.2) *
        (∫ v, F (mixNormals (√t) (√(1-t)) z.1 v) ∂normalVector ι) ∂normalPairLaw ι := by
  have hh := normalCorrelation_perturb hq hb hf hr ht ht'
    (show |(0:ℝ)| < 1-t by rw [abs_zero]; exact sub_pos.mpr ht')
  simpa only [zero_div,zero_smul,add_zero,zero_pow (show 2 ≠ 0 by decide),
    sub_zero,mixNormals] using hh

end FPP3
