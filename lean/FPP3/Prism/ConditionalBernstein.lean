module

public import FPP3.Prism.GaussianBernstein
public import FPP3.Prism.NormalAverageLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian exponential moments for conditionally centered tests
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {q F : Ω × (ι → ℝ) → ℝ} {t : ℝ}

theorem slice_square_integrable (hL : 0 ≤ L) (hm : Measurable F)
    (hf : ∀ x, EuclideanLipSq L (fun y => F (x,y)))
    (hc : ∀ x, (∫ y, F (x,y) ∂normalVector ι) = 0) :
    Integrable (fun z => F z^2) (P.prod (normalVector ι)) := by
  have hh : Measurable (fun z => F z^2) := hm.pow_const _
  refine integrable_nonnegative_prod hh (fun _ => sq_nonneg _)
    (fun x => (euclideanLipSq_memLp hL (hf x)).integrable_sq) ?_
  refine Integrable.of_bound hh.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable ((π/2)^2*L)
    (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (integral_nonneg (fun _ => sq_nonneg _))]
  have hv := normalVector_variance hL (hf x)
  rw [variance_eq_integral (euclideanLipSq_memLp hL (hf x)).aemeasurable,hc] at hv
  simpa only [sub_zero] using hv

theorem slice_exp_integrable (hL : 0 ≤ L) (hm : Measurable F)
    (hf : ∀ x, EuclideanLipSq L (fun y => F (x,y)))
    (hc : ∀ x, (∫ y, F (x,y) ∂normalVector ι) = 0) (t : ℝ) :
    Integrable (fun z => exp (t * F z)) (P.prod (normalVector ι)) := by
  have hh : Measurable (fun z => exp (t * F z)) := (measurable_const.mul hm).exp
  have hi (x) := normalVector_concentration hL (hf x) t
  simp only [hc,sub_zero] at hi
  refine integrable_nonnegative_prod hh (fun _ => (exp_pos _).le) (fun x => (hi x).1) ?_
  refine Integrable.of_bound hh.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable
    (exp ((t*(π/2))^2 * L / 2)) (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (integral_nonneg (fun _ => (exp_pos _).le))]
  exact (hi x).2

theorem conditional_bernstein (hL : 0 ≤ L) (hm : Measurable F)
    (hf : ∀ x, EuclideanLipSq L (fun y => F (x,y)))
    (hc : ∀ x, (∫ y, F (x,y) ∂normalVector ι) = 0)
    (hs : (π/2)^2 * (t^2 * L) ≤ 1 / 12) :
    (∫ z, exp (t * F z) ∂P.prod (normalVector ι)) ≤ 1 + 2*t^2*(∫ z, F z^2 ∂P.prod (normalVector ι)) := by
  have hi := slice_exp_integrable (P := P) hL hm hf hc t
  have hj := slice_square_integrable (P := P) hL hm hf hc
  have hh (x : Ω) : (∫ y, exp (t * F (x,y)) ∂normalVector ι) ≤ 1 + 2*t^2*(∫ y, F (x,y)^2 ∂normalVector ι) := by
    have hu := normalVector_bernstein hL (hf x) t hs
    rw [variance_eq_integral (euclideanLipSq_memLp hL (hf x)).aemeasurable,hc] at hu
    simpa only [sub_zero,mul_assoc] using hu
  rw [integral_prod _ hi,integral_prod _ hj]
  have hk : Integrable (fun x => 1 + 2*t^2*(∫ y, F (x,y)^2 ∂normalVector ι)) P :=
    (integrable_const _).add (hj.integral_prod_left.const_mul _)
  refine (integral_mono hi.integral_prod_left hk hh).trans_eq ?_
  rw [integral_add (integrable_const _) (hj.integral_prod_left.const_mul _),integral_const_mul,
    integral_const,probReal_univ,one_smul]

end FPP3
