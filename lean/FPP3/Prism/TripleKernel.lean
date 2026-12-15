module

public import FPP3.Prism.PairKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Centered Gaussian cubic monomials and mixed derivatives
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}


noncomputable def tripleKernel (i j k : ι) (x : ι → ℝ) : ℝ :=
  pairKernel j k x * x i - Pi.basisFun ℝ ι i j * x k - Pi.basisFun ℝ ι i k * x j

theorem tripleKernel_swap (i j k : ι) (x : ι → ℝ) :
    tripleKernel i j k x = tripleKernel j i k x := by
  unfold tripleKernel pairKernel
  rw [basisFun_symm j i]
  ring

theorem testMoments_tripleKernel (i j k : ι) :
    TestMoments (normalVector ι) (tripleKernel i j k) :=
  (((testMoments_pairKernel j k).mul (testMoments_coordinate i)).sub
    ((testMoments_coordinate k).const_mul _)).sub ((testMoments_coordinate j).const_mul _)

noncomputable def normalThird (F : (ι → ℝ) → ℝ) (i j k : ι) : ℝ :=
  ∫ x, F x * tripleKernel i j k x ∂normalVector ι

theorem normalThird_swap (F : (ι → ℝ) → ℝ) (i j k : ι) :
    normalThird F i j k = normalThird F j i k := by
  unfold normalThird
  simp_rw [tripleKernel_swap i j k]

theorem normalThird_expand (hf : TestMoments (normalVector ι) F) (i j k : ι) :
    normalThird F i j k = (∫ x, F x * pairKernel j k x * x i ∂normalVector ι) -
      Pi.basisFun ℝ ι i j * normalFirst F k - Pi.basisFun ℝ ι i k * normalFirst F j := by
  let e := Pi.basisFun ℝ ι i
  have he (x : ι → ℝ) : F x * tripleKernel i j k x =
      F x * pairKernel j k x * x i - e j * (F x * x k) - e k * (F x * x j) := by
    unfold tripleKernel e
    ring
  have hi := ((hf.mul (testMoments_pairKernel j k)).mul (testMoments_coordinate i)).integrable
  have hj := (hf.mul (testMoments_coordinate k)).integrable.const_mul (e j)
  have hk := (hf.mul (testMoments_coordinate j)).integrable.const_mul (e k)
  have hs : Integrable (fun x => F x * pairKernel j k x * x i - e j * (F x * x k))
      (normalVector ι) := hi.sub hj
  simp only [normalThird,he]
  rw [integral_sub hs hk,integral_sub hi hj,integral_const_mul,integral_const_mul]
  rfl

end FPP3
