module

public import FPP3.Prism.PairWick
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pairings and second coefficients of a Gaussian quadratic form
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}
variable {A : ι → ι → ℝ}


noncomputable def pairExpansion (A : ι → ι → ℝ) (x : ι → ℝ) : ℝ :=
  ∑ i, ∑ j, A i j * pairKernel i j x

theorem testMoments_pairExpansion (A : ι → ι → ℝ) :
    TestMoments (normalVector ι) (pairExpansion A) :=
  testMoments_sum _ fun i _ =>
    testMoments_sum _ fun j _ => (testMoments_pairKernel i j).const_mul (A i j)

theorem pairExpansion_pair (hf : TestMoments (normalVector ι) F) (A : ι → ι → ℝ) :
    (∫ x, F x * pairExpansion A x ∂normalVector ι) = ∑ i, ∑ j, A i j * normalSecond F i j := by
  have he (x : ι → ℝ) : F x * pairExpansion A x =
      ∑ i, ∑ j, A i j * (F x * pairKernel i j x) := by
    simp only [pairExpansion,Finset.mul_sum,mul_left_comm]
  have hi (i j : ι) := ((hf.mul (testMoments_pairKernel i j)).integrable.const_mul (A i j))
  simp_rw [he]
  rw [integral_finsetSum _ (fun i _ => integrable_finsetSum _ (fun j _ => hi i j))]
  exact Finset.sum_congr rfl fun i _ => by
    rw [integral_finsetSum _ (fun j _ => hi i j)]
    exact Finset.sum_congr rfl fun j _ => integral_const_mul _ _

theorem normalSecond_pairExpansion (A : ι → ι → ℝ) (i j : ι) :
    normalSecond (pairExpansion A) i j = A i j + A j i := by
  classical
  rw [normalSecond]
  simp_rw [mul_comm (pairExpansion A _) (pairKernel i j _)]
  rw [pairExpansion_pair (testMoments_pairKernel i j)]
  simp [normalSecond_pairKernel,Pi.basisFun_apply,Pi.single_apply,mul_ite,mul_add,
    Finset.sum_add_distrib]

end FPP3
