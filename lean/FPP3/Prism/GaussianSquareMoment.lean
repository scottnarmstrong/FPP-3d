module

public import FPP3.Prism.GaussianConcentration
public import Mathlib.Probability.Distributions.Gaussian.Fernique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Square-exponential moments from the centered Laplace transform

Integrate the Laplace bound against one additional scalar normal
variable. This gives constants independent of both the dimension
and the specific observable.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F : Ω → ℝ} {a D L : ℝ}

theorem scalar_normal_exp_mul (w : ℝ) :
    (∫ z, exp (w*z) ∂gaussianReal 0 1) = exp (w^2/2) := by
  change mgf id (gaussianReal 0 1) w = _
  simp [mgf_id_gaussianReal]

theorem square_laplace_integral (hm : Measurable F) (ha : 0 < a)
    (hi : Integrable (fun z => exp (D*z^2)) (gaussianReal 0 1))
    (hf : ∀ t, Integrable (fun x => exp (t * F x)) P)
    (hb : ∀ t, (∫ x, exp (t * F x) ∂P) ≤ exp (L * t^2))
    (hc : 2*a*L ≤ D) :
    Integrable (fun x => exp (a * F x^2)) P ∧
      (∫ x, exp (a * F x^2) ∂P) ≤ ∫ z, exp (D*z^2) ∂gaussianReal 0 1 := by
  let G := fun z : ℝ × Ω => exp ((√(2*a)*z.1) * F z.2)
  have hg : Measurable G := by unfold G; fun_prop
  have hh (t : ℝ) : (∫ x, G (t,x) ∂P) ≤ exp (D*t^2) := by
    refine (hb (√(2*a)*t)).trans (exp_le_exp.mpr ?_)
    rw [mul_pow,sq_sqrt (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right hc (sq_nonneg t)]
  have he (x : Ω) : (∫ z, G (z,x) ∂gaussianReal 0 1) = exp (a * F x^2) := by
    have hu (z : ℝ) : G (z,x) = exp ((√(2*a)*F x)*z) := by
      unfold G
      rw [mul_right_comm]
    simp_rw [hu]
    rw [scalar_normal_exp_mul,mul_pow,sq_sqrt (by positivity)]
    congr 1
    ring
  have hj : Integrable G ((gaussianReal 0 1).prod P) := by
    refine integrable_nonnegative_prod hg (fun _ => (exp_pos _).le) (fun t => hf (√(2*a)*t)) ?_
    refine hi.mono' hg.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable ?_
    refine ae_of_all _ fun t => ?_
    rw [Real.norm_eq_abs,abs_of_nonneg (integral_nonneg (fun _ => (exp_pos _).le))]
    exact hh t
  have hv := integral_mono hj.integral_prod_left hi hh
  rw [← integral_prod G hj,integral_prod_symm G hj] at hv
  have hk := hj.integral_prod_right
  simp_rw [he] at hv hk
  exact ⟨hk,hv⟩

theorem uniform_square_laplace (hL : 0 ≤ L) :
    ∃ a K : ℝ, 0 < a ∧ 0 < K ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {F : Ω → ℝ},
      Measurable F → (∀ t, Integrable (fun x => exp (t * F x)) P) →
      (∀ t, (∫ x, exp (t * F x) ∂P) ≤ exp (L * t^2)) →
      Integrable (fun x => exp (a * F x^2)) P ∧ (∫ x, exp (a * F x^2) ∂P) ≤ K := by
  obtain ⟨D,hD,hi⟩ := IsGaussian.exists_integrable_exp_sq (gaussianReal 0 1)
  simp only [Real.norm_eq_abs,sq_abs] at hi
  let K := ∫ z, exp (D*z^2) ∂gaussianReal 0 1
  let a := D / (2*(L+1))
  have ha : 0 < a := by unfold a; positivity
  have hc : 2*a*L ≤ D := by
    have hh := (div_mul_cancel₀ D (show 2*(L+1) ≠ 0 by positivity))
    unfold a at *
    linarith only [ha,hh]
  refine ⟨a,max 1 K,ha,zero_lt_one.trans_le (le_max_left _ _),?_⟩
  intro Ω _ P _ F hm hf hb
  obtain ⟨hj,hh⟩ := square_laplace_integral hm ha hi hf hb hc
  exact ⟨hj,hh.trans (le_max_right _ _)⟩

end FPP3
