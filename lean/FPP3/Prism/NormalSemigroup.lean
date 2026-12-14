module

public import FPP3.Prism.NormalAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Composition of two Gaussian projections
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

theorem split_normal_coefficients {x y z : ℝ} (h : x^2 + y^2 = z^2) :
    ∃ r s : ℝ, r^2+s^2 = 1 ∧ z*r = x ∧ z*s = y := by
  by_cases hz : z = 0
  · subst z
    refine ⟨1,0,by norm_num,?_,?_⟩ <;> nlinarith only [h,sq_nonneg x,sq_nonneg y]
  refine ⟨x/z,y/z,?_,mul_div_cancel₀ _ hz,mul_div_cancel₀ _ hz⟩
  rw [div_pow,div_pow,← add_div,h,div_self (pow_ne_zero _ hz)]

omit [Fintype ι] in
theorem normalMix_reduce (h : ∀ i, a i^2 + b i^2 = 1)
    (h' : ∀ i, c i^2 + d i^2 = 1) (hu : ∀ i, u i^2 + v i^2 = 1) (he : ∀ i, a i * c i = u i) :
    ∃ l r : ι → ℝ, (∀ i, l i^2+r i^2=1) ∧
      ∀ x y z, normalMix a b (normalMix c d x y) z = normalMix u v x (normalMix l r y z) := by
  have hh (i : ι) : (a i*d i)^2 + b i^2 = v i^2 := by
    have hi := hu i
    rw [← he i,mul_pow] at hi
    rw [mul_pow]
    linarith only [h i,hi,congrArg (fun t => a i^2*t) (h' i)]
  choose l r hr hl hr' using fun i => split_normal_coefficients (hh i)
  refine ⟨l,r,hr,?_⟩
  intro x y z
  funext i
  simp only [normalMix,Pi.add_apply,Pi.mul_apply]
  rw [← he i]
  linarith only [congrArg (fun t => t*y i) (hl i),congrArg (fun t => t*z i) (hr' i)]

theorem normalAverage_comp_apply (h : ∀ i, a i^2 + b i^2 = 1)
    (h' : ∀ i, c i^2 + d i^2 = 1) (hu : ∀ i, u i^2 + v i^2 = 1) (he : ∀ i, a i * c i = u i)
    (hf : Measurable F) (x : ι → ℝ)
    (hi : Integrable (fun y => F (normalMix u v x y)) (normalVector ι)) :
    normalAverage c d (normalAverage a b F) x = normalAverage u v F x := by
  obtain ⟨l,r,hr,hh⟩ := normalMix_reduce h h' hu he
  have hm : Measurable (fun y => F (normalMix u v x y)) :=
    hf.comp ((measurable_normalMix u v).comp measurable_prodMk_left)
  have hk := normalAverage_integral hr hm hi
  unfold normalAverage at hk ⊢
  simp_rw [hh]
  exact hk

theorem normalAverage_comp_unit (h : ∀ i, a i^2 + b i^2 = 1)
    (h' : ∀ i, c i^2 + d i^2 = 1) (hu : ∀ i, u i^2 + v i^2 = 1) (he : ∀ i, a i * c i = u i)
    (hq : UnitLikelihood q) :
    normalAverage c d (normalAverage a b q) = normalAverage u v q := by
  funext x
  refine normalAverage_comp_apply h h' hu he hq.1 x ?_
  have hi := likelihood_preserving ((measurable_normalMix u v).comp
    (measurable_prodMk_left (x := x))) hq
  exact likelihood_integrable hi

end FPP3
