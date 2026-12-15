module

public import FPP3.Prism.BoundedTest
public import FPP3.Prism.NormalDirection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translations, coordinates and polynomial moments of Gaussian tests
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}


theorem TestMoments.shift (hf : TestMoments (normalVector ι) F) (v : ι → ℝ) :
    TestMoments (normalVector ι) (fun x => F (x+v)) := by
  have hm := hf.1.comp (measurable_id.add (measurable_const (a := v)))
  refine ⟨hm,fun n => ?_⟩
  let G := fun x => |F x^n| + 1
  have hh : TestMoments (normalVector ι) G := (hf.pow n).abs.add (testMoments_const _)
  have hi := normalTilt_memLp v
  have hj : 1 ≤ ∫ x, G (x+v) ∂normalVector ι := by
    rw [normalVector_translation,← normalTilt_mean v]
    refine integral_mono (hi.integrable (by norm_num)) (hi.integrable_mul hh.memLp) fun x => ?_
    exact le_mul_of_one_le_right (exp_pos _).le (le_add_of_nonneg_left (abs_nonneg _))
  have hk : Integrable (fun x => G (x+v)) (normalVector ι) := by
    by_contra hn
    rw [integral_undef hn] at hj
    norm_num at hj
  refine hk.mono' (hm.pow_const n).aestronglyMeasurable (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs]
  exact le_add_of_nonneg_right zero_le_one

theorem testMoments_linear (v : ι → ℝ) : TestMoments (normalVector ι) (normalLinear v) := by
  have h : 0 ≤ ∑ i, v i^2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  exact ⟨(euclideanLipSq_lipschitz h (normalLinear_lip v)).continuous.measurable,
    euclideanLipSq_pow h (normalLinear_lip v)⟩

theorem normalLinear_basis (i : ι) (x : ι → ℝ) :
    normalLinear (Pi.basisFun ℝ ι i) x = x i := by
  classical
  simp [normalLinear,Pi.basisFun_apply,Pi.single_apply]

theorem testMoments_coordinate (i : ι) : TestMoments (normalVector ι) (fun x => x i) := by
  simpa only [normalLinear_basis] using
    (show TestMoments (normalVector ι) (fun x => normalLinear (Pi.basisFun ℝ ι i) x)
      from testMoments_linear _)

theorem normalVector_basis_deriv (hf : TestMoments (normalVector ι) F) (i : ι) :
    HasDerivAt (fun h : ℝ => ∫ x, F (x+h • Pi.basisFun ℝ ι i) ∂normalVector ι)
      (∫ x, F x * x i ∂normalVector ι) 0 := by
  simpa only [normalLinear_basis,mul_comm] using normalVector_shift_deriv hf.memLp (Pi.basisFun ℝ ι i)

end FPP3
