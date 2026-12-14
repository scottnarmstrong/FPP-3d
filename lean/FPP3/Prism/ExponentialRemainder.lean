module

public import FPP3.Prism.GaussianConcentration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gradient of the exponential remainder

Subtracting the tangent makes the derivative vanish at the origin.
Poincaré then bounds the variance of the remainder by a small multiple
of the second moment of exp(F) minus one.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {F : (ι → ℝ) → ℝ} {L : ℝ}

theorem exp_remainder_gradient (x : ι → ℝ) (hx : DifferentiableAt ℝ F x) :
    DifferentiableAt ℝ (fun y => exp (F y) - 1 - F y) x ∧
    gradientEnergy (fun y => exp (F y) - 1 - F y) x =
      (exp (F x) - 1)^2 * gradientEnergy F x := by
  have hh : HasFDerivAt (fun y => exp (F y) - 1 - F y)
      (exp (F x) • fderiv ℝ F x - fderiv ℝ F x) x :=
    (hx.hasFDerivAt.exp.sub_const 1).sub hx.hasFDerivAt
  refine ⟨hh.differentiableAt,?_⟩
  unfold gradientEnergy coordinateGradient
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [hh.fderiv,sub_apply,smul_apply,smul_eq_mul]
  ring

theorem exp_remainder_variance (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hz : MemLp (fun x => exp (F x) - 1) 2 (normalVector ι)) :
    variance (fun x => exp (F x) - 1 - F x) (normalVector ι) ≤
      (π/2)^2 * L * ∫ x, (exp (F x) - 1)^2 ∂normalVector ι := by
  let R := fun x => exp (F x) - 1 - F x
  have hl := euclideanLipSq_lipschitz hL hf
  have hh : LocallyLipschitz R := by
    have hc : ContDiff ℝ 1 (fun t => exp t - 1 - t) := by fun_prop
    exact hc.locallyLipschitz.comp hl.locallyLipschitz
  have hd := normalVector_ae_differentiableAt hl
  have hi : Integrable R (normalVector ι) :=
    (hz.sub (euclideanLipSq_memLp hL hf)).integrable (by norm_num)
  have he : ∀ᵐ x ∂normalVector ι, gradientEnergy R x ≤ L * (exp (F x) - 1)^2 := by
    filter_upwards [hd] with x hx
    unfold R
    rw [(exp_remainder_gradient x hx).2,mul_comm]
    exact mul_le_mul_of_nonneg_right (euclideanLipSq_gradient hL hf x) (sq_nonneg _)
  have hj : Integrable (fun x => L * (exp (F x) - 1)^2) (normalVector ι) :=
    hz.integrable_sq.const_mul _
  have hk : Integrable (gradientEnergy R) (normalVector ι) := by
    refine hj.mono' (measurable_gradientEnergy R).aestronglyMeasurable ?_
    filter_upwards [he] with x hx
    rw [Real.norm_eq_abs,abs_of_nonneg (gradientEnergy_nonneg R x)]
    exact hx
  refine (normalVector_poincare hh (hd.mono fun x hx => (exp_remainder_gradient x hx).1)
    hi hk).trans ?_
  rw [mul_assoc,← integral_const_mul L]
  exact mul_le_mul_of_nonneg_left (integral_mono_ae hk hj he) (sq_nonneg _)

end FPP3
