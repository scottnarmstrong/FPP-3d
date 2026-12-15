module

public import FPP3.Prism.TripleKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Differentiating a second coefficient of a translated test
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}


theorem normalSecond_shift (hf : TestMoments (normalVector ι) F) (v : ι → ℝ) (j k : ι) :
    normalSecond (fun x => F (x+v)) j k =
      (∫ x, F (x+v)*pairKernel j k (x+v) ∂normalVector ι) -
      v j*normalFirst (fun x => F (x+v)) k - v k*normalFirst (fun x => F (x+v)) j -
      v j*v k*(∫ x, F (x+v) ∂normalVector ι) := by
  let G := fun x => F (x+v)
  have he (x : ι → ℝ) : G x * pairKernel j k x =
      G x*pairKernel j k (x+v) - v j*(G x*x k) - v k*(G x*x j) - v j*v k*G x := by
    simp only [pairKernel,Pi.add_apply]
    ring
  have hg := hf.shift v
  have hi := ((hf.mul (testMoments_pairKernel j k)).shift v).integrable
  have hj := (hg.mul (testMoments_coordinate k)).integrable.const_mul (v j)
  have hk := (hg.mul (testMoments_coordinate j)).integrable.const_mul (v k)
  have hs : Integrable (fun x => G x*pairKernel j k (x+v) - v j*(G x*x k))
      (normalVector ι) := hi.sub hj
  have ht : Integrable (fun x => G x*pairKernel j k (x+v) - v j*(G x*x k) - v k*(G x*x j))
      (normalVector ι) := hs.sub hk
  change normalSecond G j k = _
  simp only [normalSecond,he]
  rw [integral_sub ht (hg.integrable.const_mul _),integral_sub hs hk,integral_sub hi hj,
    integral_const_mul,integral_const_mul,integral_const_mul]
  rfl

theorem normalSecond_basis_deriv (hf : TestMoments (normalVector ι) F) (i j k : ι) :
    HasDerivAt (fun h : ℝ => normalSecond (fun x => F (x+h • Pi.basisFun ℝ ι i)) j k)
      (normalThird F i j k) 0 := by
  have hv (l : ι) := (hasDerivAt_id' (0:ℝ)).mul_const (Pi.basisFun ℝ ι i l)
  have hh := (((normalVector_basis_deriv (hf.mul (testMoments_pairKernel j k)) i).sub
    ((hv j).mul (normalFirst_basis_deriv hf i k))).sub
    ((hv k).mul (normalFirst_basis_deriv hf i j))).sub
    (((hv j).mul (hv k)).mul (normalVector_basis_deriv hf i))
  simp only [Pi.mul_apply,mul_zero,zero_mul,zero_smul,add_zero,one_mul,sub_zero] at hh
  simp only [normalSecond_shift hf,Pi.smul_apply,smul_eq_mul,normalThird_expand hf]
  convert hh using 1

end FPP3
