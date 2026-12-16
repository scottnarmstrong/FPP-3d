module

public import FPP3.Braids.BraidMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A quadratic bound for the lower Laplace transform

Square the tangent inequality at half the argument when the tangent
is nonnegative. On the other half-line pay for a cubic remainder with
an exponential moment at the smaller scale.
-/

public section

open MeasureTheory ProbabilityTheory Real

namespace FPP3

variable {Q R : ℝ}

theorem laplace_quadratic (x : ℝ) (hQ : 0 < Q) (hR : 0 < R) :
    R^2 + x^2/4 ≤ R^2 * exp (-x/R) + R*x + (6*Q^3/R) * exp (|x|/Q) := by
  by_cases hx : x ≤ 2*R
  · have hh : R-x/2 ≤ R * exp (-x/(2*R)) := by
      have hh := mul_le_mul_of_nonneg_left (add_one_le_exp (-x/(2*R))) hR.le
      refine le_trans (le_of_eq ?_) hh
      field_simp
      ring
    have hs := pow_le_pow_left₀ (by linarith only [hx]) hh 2
    rw [mul_pow, sq (exp _), ← exp_add,
      show -x/(2*R) + -x/(2*R) = -x/R by ring] at hs
    exact le_trans (by linarith only [hs]) (le_add_of_nonneg_right (by positivity))
  have hx' : 0 ≤ x := by linarith only [hx,hR]
  have hc : x^3 ≤ (6*Q^3) * exp (|x|/Q) := by
    have hh := Real.pow_div_factorial_le_exp (|x|/Q) (by positivity) 3
    rw [abs_of_nonneg hx',div_pow] at hh
    norm_num [Nat.factorial] at hh
    rw [abs_of_nonneg hx']
    field_simp at hh
    linarith only [hh]
  have he : x^2/4 ≤ (6*Q^3/R) * exp (|x|/Q) := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hR]
    refine le_trans ?_ hc
    nlinarith only [mul_le_mul_of_nonneg_right (show R ≤ 4*x by linarith only [hx,hR])
      (sq_nonneg x)]
  have he' : R^2 ≤ R*x := by nlinarith only [hR,hx]
  exact add_le_add (he'.trans (le_add_of_nonneg_left (by positivity))) he

theorem laplace_mean_lower {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X : Ω → ℝ} {M k : ℝ}
    (hm : Measurable X) (hX : ∀ ω, |X ω| ≤ M) (hQ : 0 < Q) (hR : 0 < R)
    (he : braidMoment P X Q ≤ 2) (hi : Integrable (fun ω => exp (-X ω/R)) P)
    (hl : (∫ ω, exp (-X ω/R) ∂P) ≤ 1 + 1/k) :
    (variance X P)/4 ≤ R^2/k + R * (∫ ω, X ω ∂P) + 12*Q^3/R := by
  have hx : Integrable X P := Integrable.of_bound hm.aestronglyMeasurable M
    (ae_of_all _ fun ω => by simpa only [Real.norm_eq_abs] using hX ω)
  have hx' : Integrable (fun ω => X ω ^ 2) P := by
    apply Integrable.of_bound (hm.pow_const 2).aestronglyMeasurable (M^2)
    exact ae_of_all _ fun ω => by
      rw [Real.norm_of_nonneg (sq_nonneg _),← sq_abs]
      exact pow_le_pow_left₀ (abs_nonneg _) (hX ω) _
  have hx'' := variance_le_expectation_sq hm.aestronglyMeasurable (μ := P)
  have hq := integrable_braidMoment hm.aemeasurable hX hQ (P := P)
  have ht := integral_mono ((integrable_const (R^2)).add (hx'.div_const 4))
    (((hi.const_mul (R^2)).add (hx.const_mul R)).add (hq.const_mul (6*Q^3/R)))
    (fun ω => laplace_quadratic (X ω) hQ hR)
  simp only [Pi.add_apply, Pi.pow_apply] at ht hx''
  have hi' : Integrable (fun ω => R^2 * exp (-X ω/R) + R * X ω) P :=
    (hi.const_mul _).add (hx.const_mul _)
  rw [integral_add (integrable_const _) (hx'.div_const _),
    integral_add hi' (hq.const_mul _),
    integral_add (hi.const_mul _) (hx.const_mul _),
    integral_const, probReal_univ, one_smul, integral_div,
    integral_const_mul, integral_const_mul, integral_const_mul] at ht
  unfold braidMoment at he
  have he' := mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ 6*Q^3/R)
  have hl' := mul_le_mul_of_nonneg_left hl (sq_nonneg R)
  rw [show 6*Q^3/R*2 = 12*Q^3/R by ring] at he'
  rw [show R^2*(1+1/k) = R^2 + R^2/k by ring] at hl'
  linarith only [ht,hx'',he',hl']

end FPP3
