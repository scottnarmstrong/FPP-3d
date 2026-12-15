module

public import FPP3.Prism.UniformTilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform Gaussian envelopes for the moving projection and Stein derivative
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


theorem uniform_vector_component (hp : ∀ i, ∃ M, ∀ h, |p h i| ≤ M) (i : ι) :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1) (fun h _ => p h i) := by
  obtain ⟨M,hm⟩ := hp i
  exact uniformTest_bound (fun _ => measurable_const) (fun h _ _ => hm h)

theorem uniform_vector_product (hp : ∀ i, ∃ M, ∀ h, |p h i| ≤ M)
    (hp' : ∀ i, ∃ M, ∀ h, |p' h i| ≤ M) :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1) (fun h _ => normalLinear (p h) (p' h)) :=
  uniformTest_sum _ fun j _ =>
    (uniform_vector_component hp' j).mul (uniform_vector_component hp j)

theorem uniform_shift_projection (hp : ∀ i, ∃ M, ∀ h, |p h i| ≤ M) (i : ι) :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1)
      (fun h x => normalLinear (p h) (x - h • Pi.basisFun ℝ ι i)) :=
  uniformTest_sum _ fun j _ =>
    (uniform_shift_coordinate i j).mul (uniform_vector_component hp j)

theorem uniform_stein_kernel (ht : t ∈ Icc 0 u) (p : ℝ → ι → ℝ) (i : ι) :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1)
      (fun h x => normalStein u t (p h) (x - h • Pi.basisFun ℝ ι i)) :=
  uniformTest_bound (fun h => (bounded_normalStein ht (p h)).1.comp
    (measurable_id.sub measurable_const))
    (fun h _ _ => steinKernel_coarse ht (linearNormSq_nonneg (p h)) _)

theorem uniform_stein_shift (ht : t ∈ Icc 0 u) (hp : ∀ i, ∃ M, ∀ h, |p h i| ≤ M)
    (hp' : ∀ i, ∃ M, ∀ h, |p' h i| ≤ M) (i : ι) :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1)
      (fun h x => (x i - h)*normalStein u t (p h) (x - h • Pi.basisFun ℝ ι i) +
      normalSteinD u t (p h) (p' h) (x - h • Pi.basisFun ℝ ι i) - normalSteinX u t (p h) (x - h • Pi.basisFun ℝ ι i) * p h i) := by
  have hx : UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1)
      (fun h x => normalSteinX u t (p h) (x - h • Pi.basisFun ℝ ι i)) :=
    uniformTest_bound (fun h => (bounded_normalSteinX ht (p h)).1.comp
      (measurable_id.sub measurable_const))
      (fun h _ _ => steinX_coarse ht (linearNormSq_nonneg (p h)) _)
  have hv : UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1)
      (fun h x => steinV u t (∑ j, p h j^2) (normalLinear (p h) (x - h • Pi.basisFun ℝ ι i))) := by
    refine uniformTest_bound ?_ (fun h _ _ => steinV_bound ht (linearNormSq_nonneg (p h)) _)
    intro h
    unfold steinV normalLinear
    fun_prop
  have hd : UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1)
      (fun h x => normalSteinD u t (p h) (p' h) (x - h • Pi.basisFun ℝ ι i)) :=
    (hv.mul ((uniform_vector_product hp hp').const_mul 2)).add
      (hx.mul (uniform_shift_projection hp' i))
  exact ((((testMoments_coordinate i).uniform _).sub (uniform_shift_parameter ι)).mul
    (uniform_stein_kernel ht p i) |>.add hd).sub (hx.mul (uniform_vector_component hp i))

end FPP3
