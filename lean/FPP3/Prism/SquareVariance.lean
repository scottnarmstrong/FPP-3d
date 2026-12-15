module

public import FPP3.Prism.GaussianBernstein
public import FPP3.Prism.NormalVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fourth moment estimate proportional to the second moment
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι} {ρ R' : ℕ → ℝ}

theorem square_gradient (x : ι → ℝ) (hx : DifferentiableAt ℝ F x) :
    DifferentiableAt ℝ (fun y => F y ^ 2) x ∧
    gradientEnergy (fun y => F y ^ 2) x = 4 * (F x)^2 * gradientEnergy F x := by
  have hh : HasFDerivAt (fun y => F y ^ 2)
      (F x • fderiv ℝ F x + F x • fderiv ℝ F x) x := by
    rw [show (fun y => F y ^ 2) = F * F by funext y; rw [Pi.mul_apply,sq]]
    exact hx.hasFDerivAt.mul hx.hasFDerivAt
  refine ⟨hh.differentiableAt,?_⟩
  unfold gradientEnergy coordinateGradient
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [hh.fderiv,add_apply,smul_apply,smul_eq_mul]
  ring

theorem normalVector_square_variance (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    variance (fun x => F x ^ 2) (normalVector ι) ≤
      (π/2)^2 * (4*L) * ∫ x, F x^2 ∂normalVector ι := by
  let G := fun x => F x ^ 2
  have hl := euclideanLipSq_lipschitz hL hf
  have hh : LocallyLipschitz G := by
    have hc : ContDiff ℝ 1 (fun t : ℝ => t^2) := by fun_prop
    exact hc.locallyLipschitz.comp hl.locallyLipschitz
  have hd := normalVector_ae_differentiableAt hl
  have hi : Integrable G (normalVector ι) := (euclideanLipSq_memLp hL hf).integrable_sq
  have he : ∀ᵐ x ∂normalVector ι, gradientEnergy G x ≤ 4 * L * (F x)^2 := by
    filter_upwards [hd] with x hx
    unfold G
    rw [(square_gradient x hx).2,mul_assoc,mul_comm ((F x)^2),← mul_assoc]
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (euclideanLipSq_gradient hL hf x) (by norm_num)) (sq_nonneg _)
  have hj : Integrable (fun x => 4 * L * (F x)^2) (normalVector ι) := hi.const_mul _
  have hk : Integrable (gradientEnergy G) (normalVector ι) := by
    refine hj.mono' (measurable_gradientEnergy G).aestronglyMeasurable ?_
    filter_upwards [he] with x hx
    rw [Real.norm_eq_abs,abs_of_nonneg (gradientEnergy_nonneg G x)]
    exact hx
  refine (normalVector_poincare hh (hd.mono fun x hx => (square_gradient x hx).1)
    hi hk).trans ?_
  rw [mul_assoc,← integral_const_mul (4 * L)]
  exact mul_le_mul_of_nonneg_left (integral_mono_ae hk hj he) (sq_nonneg _)

theorem square_lip {x y : ℝ} (hx : x^2 ≤ E) (hy : y^2 ≤ E)
    (hxy : (x-y)^2 ≤ M) :
    (x^2-y^2)^2 ≤ 4 * E * M := by
  rw [sq_sub_sq,mul_pow]
  exact mul_le_mul (by nlinarith only [hx,hy,sq_nonneg (x-y)]) hxy (sq_nonneg _)
    (by have := (sq_nonneg x).trans hx; positivity)

theorem euclideanLipSq_square (hf : EuclideanLipSq L F) (hb : ∀ x, F x^2 ≤ E) :
    EuclideanLipSq (4*E*L) (fun x => F x ^ 2) := by
  intro x y
  rw [mul_assoc]
  exact square_lip (hb x) (hb y) (hf x y)

end FPP3
