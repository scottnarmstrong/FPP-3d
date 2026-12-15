module

public import FPP3.Prism.TestShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian projection onto the centered quadratic monomials
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}


theorem basisFun_symm (i j : ι) :
    Pi.basisFun ℝ ι i j = Pi.basisFun ℝ ι j i := by
  classical
  by_cases h : i = j <;> simp [Pi.basisFun_apply,h,Ne.symm]

noncomputable def pairKernel (i j : ι) (x : ι → ℝ) : ℝ :=
  x i * x j - Pi.basisFun ℝ ι i j

theorem pairKernel_symm (i j : ι) (x : ι → ℝ) : pairKernel i j x = pairKernel j i x := by
  rw [pairKernel,pairKernel,mul_comm,basisFun_symm]

theorem testMoments_pairKernel (i j : ι) : TestMoments (normalVector ι) (pairKernel i j) :=
  ((testMoments_coordinate i).mul (testMoments_coordinate j)).sub (testMoments_const _)

noncomputable def normalSecond (F : (ι → ℝ) → ℝ) (i j : ι) : ℝ :=
  ∫ x, F x * pairKernel i j x ∂normalVector ι

theorem normalSecond_symm (F : (ι → ℝ) → ℝ) (i j : ι) :
    normalSecond F i j = normalSecond F j i := by
  unfold normalSecond
  simp_rw [pairKernel_symm i j]

theorem normalSecond_sub (hf : TestMoments (normalVector ι) F)
    (hg : TestMoments (normalVector ι) G) (i j : ι) :
    normalSecond (fun x => F x - G x) i j = normalSecond F i j - normalSecond G i j := by
  simp only [normalSecond,sub_mul]
  exact integral_sub (hf.mul (testMoments_pairKernel i j)).integrable
    (hg.mul (testMoments_pairKernel i j)).integrable

theorem normalSecond_expand (hf : TestMoments (normalVector ι) F) (i j : ι) :
    normalSecond F i j = (∫ x, (F x * x j) * x i ∂normalVector ι) -
      (∫ x, F x ∂normalVector ι) * Pi.basisFun ℝ ι i j := by
  have he (x : ι → ℝ) : F x * pairKernel i j x =
      F x * x j * x i - F x * Pi.basisFun ℝ ι i j := by unfold pairKernel; ring
  simp only [normalSecond,he]
  rw [integral_sub ((hf.mul (testMoments_coordinate j)).mul (testMoments_coordinate i)).integrable
    (hf.integrable.mul_const _),integral_mul_const]

theorem normalFirst_basis_deriv (hf : TestMoments (normalVector ι) F) (i j : ι) :
    HasDerivAt (fun h : ℝ => normalFirst (fun x => F (x+h • Pi.basisFun ℝ ι i)) j)
      (normalSecond F i j) 0 := by
  let e := Pi.basisFun ℝ ι i
  have he (h : ℝ) :
      normalFirst (fun x => F (x+h • e)) j =
        (∫ x, F (x+h • e) * (x+h • e) j ∂normalVector ι) -
        (∫ x, F (x+h • e) ∂normalVector ι) * (h * e j) := by
    have hi := hf.shift (h • e)
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,mul_add]
    rw [integral_add (hi.mul (testMoments_coordinate j)).integrable (hi.integrable.mul_const _),
      integral_mul_const,add_sub_cancel_right]
    rfl
  change HasDerivAt (fun h : ℝ => normalFirst (fun x => F (x+h • e)) j) _ _
  simp_rw [he]
  have hh := (normalVector_basis_deriv (hf.mul (testMoments_coordinate j)) i).sub
    ((normalVector_basis_deriv hf i).mul ((hasDerivAt_id' (0:ℝ)).mul_const (e j)))
  simp only [mul_zero,zero_mul,zero_smul,add_zero,one_mul,zero_add,e] at hh
  rw [normalSecond_expand hf]
  convert hh using 1

end FPP3
