module

public import FPP3.Prism.UniformStein
public import FPP3.Prism.ArrayQuartic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Differentiating a tilted Stein kernel with a moving slope
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}
variable {D' : ι → ι → ℝ}
variable {p p' : ℝ → ι → ℝ} {S' : Set ℝ}


theorem vector_norm_deriv (hd : ∀ i, HasDerivAt (fun h => p h i) (p' a i) a) :
    HasDerivAt (fun h => ∑ j, p h j^2) (2 * normalLinear (p a) (p' a)) a := by
  simp only [normalLinear,Finset.mul_sum]
  refine sum_derivative_at (F := fun j h => p h j^2)
    (D := fun j h => 2 * (p' h j * p h j)) Finset.univ fun j _ => ?_
  convert (hd j).pow 2 using 1
  push_cast
  ring

theorem vector_shift_deriv (hd : ∀ i, HasDerivAt (fun h => p h i) (p' a i) a) (i : ι) (x : ι → ℝ) :
    HasDerivAt (fun h => normalLinear (p h) (x - h • Pi.basisFun ℝ ι i)) (normalLinear (p' a) (x - a • Pi.basisFun ℝ ι i) - p a i) a := by
  let e := Pi.basisFun ℝ ι i
  have he (v : ι → ℝ) : normalLinear v e = v i :=
    (normalLinear_swap _ _).trans (normalLinear_basis _ _)
  rw [← he (p a)]
  simp only [normalLinear,← Finset.sum_sub_distrib]
  refine sum_derivative_at (F := fun j h => (x-h • e) j * p h j)
    (D := fun j h => (x-h • e) j * p' h j - e j * p h j) Finset.univ fun j _ => ?_
  have hh := ((((hasDerivAt_id' a).mul_const (e j)).const_sub (x j))).mul (hd j)
  convert hh using 1
  simp only [Pi.sub_apply,Pi.smul_apply,smul_eq_mul,e]
  ring

theorem stein_shift_deriv (hd : ∀ i, HasDerivAt (fun h => p h i) (p' a i) a) (u t : ℝ) (i : ι) (x : ι → ℝ) :
    HasDerivAt (fun h => normalStein u t (p h) (x - h • Pi.basisFun ℝ ι i))
      (normalSteinD u t (p a) (p' a) (x - a • Pi.basisFun ℝ ι i) - normalSteinX u t (p a) (x - a • Pi.basisFun ℝ ι i) * p a i) a := by
  have hh := steinKernel_deriv (vector_norm_deriv hd) (vector_shift_deriv hd i x) u t
  convert hh using 1
  · rfl
  simp only [normalSteinD,normalSteinX]
  ring

theorem tilted_stein_deriv (hd : ∀ i, HasDerivAt (fun h => p h i) (p' a i) a) (u t : ℝ) (i : ι) (x : ι → ℝ) :
    HasDerivAt (fun h => exp (h*x i - h^2/2) * normalStein u t (p h) (x - h • Pi.basisFun ℝ ι i))
      (exp (a*x i - a^2/2) * ((x i - a)*normalStein u t (p a) (x - a • Pi.basisFun ℝ ι i) +
      normalSteinD u t (p a) (p' a) (x - a • Pi.basisFun ℝ ι i) - normalSteinX u t (p a) (x - a • Pi.basisFun ℝ ι i) * p a i)) a := by
  have hw := (((hasDerivAt_id' a).mul_const (x i)).sub
    (((hasDerivAt_id' a).pow 2).div_const 2)).exp
  have hh := hw.mul (stein_shift_deriv hd u t i x)
  convert hh using 1
  simp only [Pi.pow_apply,Pi.sub_apply]
  push_cast
  ring

end FPP3
