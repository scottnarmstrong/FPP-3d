module

public import FPP3.Prism.PairKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The fourth Gaussian moment by two first variations
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}


theorem normalFirst_add (hf : TestMoments (normalVector ι) F)
    (hg : TestMoments (normalVector ι) G) (i : ι) :
    normalFirst (fun x => F x + G x) i = normalFirst F i + normalFirst G i := by
  simp only [normalFirst,add_mul]
  exact integral_add (hf.mul (testMoments_coordinate i)).integrable
    (hg.mul (testMoments_coordinate i)).integrable

theorem normalFirst_const_add (hf : TestMoments (normalVector ι) F) (a : ℝ) (i : ι) :
    normalFirst (fun x => a + F x) i = normalFirst F i := by
  simpa only [one_mul] using normalFirst_affine hf.memLp a 1 i

theorem normalFirst_const_mul (a : ℝ) (F : (ι → ℝ) → ℝ) (i : ι) :
    normalFirst (fun x => a * F x) i = a * normalFirst F i := by
  simp only [normalFirst,mul_assoc,integral_const_mul]

theorem normalFirst_coordinate (i j : ι) :
    normalFirst (fun x => x j) i = Pi.basisFun ℝ ι j i := by
  rw [← normalFirst_linear (Pi.basisFun ℝ ι j)]
  exact congrArg (fun F => normalFirst F i) (funext fun x => (normalLinear_basis j x).symm)

theorem normalSecond_ignores
    (hf : TestMoments (normalVector ι) F)
    (he : ∀ h : ℝ, ∃ a : ℝ, ∀ x, F (x+h • Pi.basisFun ℝ ι i) = a + F x) (j : ι) :
    normalSecond F i j = 0 := by
  have hh := normalFirst_basis_deriv hf i j
  have hs (h : ℝ) :
      normalFirst (fun x => F (x+h • Pi.basisFun ℝ ι i)) j = normalFirst F j := by
    obtain ⟨a,ha⟩ := he h
    simp_rw [ha,normalFirst_const_add hf]
  simp_rw [hs] at hh
  exact hh.unique (hasDerivAt_const _ _)

theorem normalSecond_linear (v : ι → ℝ) (i j : ι) :
    normalSecond (normalLinear v) i j = 0 := by
  refine normalSecond_ignores (testMoments_linear v) (fun h => ?_) _
  refine ⟨normalLinear v (h • Pi.basisFun ℝ ι i),fun x => ?_⟩
  simp only [normalLinear,Pi.add_apply,add_mul,Finset.sum_add_distrib,add_comm]

theorem normalSecond_pairKernel (k l i j : ι) :
    normalSecond (pairKernel k l) i j =
      Pi.basisFun ℝ ι i k * Pi.basisFun ℝ ι l j +
      Pi.basisFun ℝ ι i l * Pi.basisFun ℝ ι k j := by
  let e := Pi.basisFun ℝ ι i
  let R := fun x : ι → ℝ => e k*x l + e l*x k
  have hr : TestMoments (normalVector ι) R :=
    ((testMoments_coordinate l).const_mul _).add ((testMoments_coordinate k).const_mul _)
  have he (h : ℝ) (x : ι → ℝ) :
      pairKernel k l (x+h • e) = h^2*e k*e l + (pairKernel k l x + h * R x) := by
    simp only [pairKernel,Pi.add_apply,Pi.smul_apply,smul_eq_mul,R]
    ring
  have hp := testMoments_pairKernel k l
  have hs (h : ℝ) :
      normalFirst (fun x => pairKernel k l (x+h • e)) j =
        normalFirst (pairKernel k l) j + h * normalFirst R j := by
    simp_rw [he, normalFirst_const_add (hp.add (hr.const_mul h)),normalFirst_add hp (hr.const_mul h),
      normalFirst_const_mul]
  have hh := normalFirst_basis_deriv hp i j
  change HasDerivAt (fun h : ℝ => normalFirst (fun x => pairKernel k l (x+h • e)) j) _ _ at hh
  simp_rw [hs] at hh
  have hz := ((hasDerivAt_id' (0:ℝ)).mul_const (normalFirst R j)).const_add
    (normalFirst (pairKernel k l) j)
  rw [one_mul] at hz
  rw [hh.unique hz]
  unfold R
  rw [normalFirst_add ((testMoments_coordinate l).const_mul _) ((testMoments_coordinate k).const_mul _),
    normalFirst_const_mul,normalFirst_const_mul,normalFirst_coordinate,normalFirst_coordinate]
end FPP3
