module

public import FPP3.Prism.SteinDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving one fresh Gaussian coordinate while the slope varies
-/

@[expose] public section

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


noncomputable def steinDerivative (u t : ℝ) (v w : ι → ℝ) (i : ι) (x : ι → ℝ) : ℝ :=
  x i * normalStein u t v x +
      normalSteinD u t v w x - normalSteinX u t v x * v i

theorem steinDerivative_moments (ht : t ∈ Icc 0 u) (v w : ι → ℝ) (i : ι) :
    TestMoments (normalVector ι) (steinDerivative u t v w i) :=
  (((testMoments_coordinate i).mul ((bounded_normalStein ht v).moments _)).add
    (moments_normalSteinD ht v w)).sub (((bounded_normalSteinX ht v).moments _).mul_const _)

theorem translated_stein_kernel (u t : ℝ) (v : ι → ℝ) (F : (ι → ℝ) → ℝ) (i : ι) (h : ℝ) :
    (∫ x, normalStein u t v x * F (x+h • Pi.basisFun ℝ ι i) ∂normalVector ι) =
      ∫ x, exp (h*x i - h^2/2) * normalStein u t v (x - h • Pi.basisFun ℝ ι i) * F x ∂normalVector ι := by
  have hh := normalVector_translation
    (fun x => normalStein u t v (x - h • Pi.basisFun ℝ ι i) * F x) (h • Pi.basisFun ℝ ι i)
  simpa only [add_sub_cancel_right,normalTilt_coordinate,mul_assoc] using hh

theorem normalStein_shift_deriv (ht : t ∈ Icc 0 u) (hp : ∀ i, ∃ M, ∀ h, |p h i| ≤ M)
    (hp' : ∀ i, ∃ M, ∀ h, |p' h i| ≤ M)
    (hd : ∀ a i, HasDerivAt (fun h => p h i) (p' a i) a)
    (hf : TestMoments (normalVector ι) F) (i : ι) :
    HasDerivAt (fun h : ℝ => ∫ x, normalStein u t (p h) x * F (x+h • Pi.basisFun ℝ ι i)
      ∂normalVector ι) (∫ x, steinDerivative u t (p 0) (p' 0) i x * F x ∂normalVector ι) 0 := by
  have ha := ((uniform_coordinate_tilt i).mul (uniform_stein_kernel ht p i)).mul (hf.uniform _)
  have hb := ((uniform_coordinate_tilt i).mul (uniform_stein_shift ht hp hp' i)).mul (hf.uniform _)
  have hh := ha.deriv hb (Ioo_mem_nhds (by norm_num : (-1:ℝ) < 0) zero_lt_one)
    (fun a _ x => (tilted_stein_deriv (hd a) u t i x).mul_const (F x))
  simp_rw [translated_stein_kernel u t (p _) F]
  simpa only [zero_mul,zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero,exp_zero,one_mul,
    zero_smul,steinDerivative] using hh

end FPP3
