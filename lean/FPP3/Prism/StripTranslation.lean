module

public import FPP3.Prism.PairDerivative
public import FPP3.Prism.PairBessel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translated Gaussian tests on a chosen set of directions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}
variable {J : Finset ι} {R : ι → ℝ → Ω → Ω} {H : Ω → (ι → ℝ) → ℝ}
    {f' g' : Ω → ℝ} {Y : ℝ → Ω → Ω}


def DirectionalTest (Y : ℝ → Ω → Ω) (f f' : Ω → ℝ) : Prop :=
  BoundedTest f ∧ BoundedTest f' ∧ ∀ w, HasDerivAt (fun h => f (Y h w)) (f' w) 0

theorem DirectionalTest.mul (hf : DirectionalTest Y f f') (hg : DirectionalTest Y g g')
    (hY : Y 0 = id) :
    DirectionalTest Y (fun w => f w * g w) (fun w => f' w * g w + f w * g' w) := by
  refine ⟨hf.1.mul hg.1,(hf.2.1.mul hg.1).add (hf.1.mul hg.2.1),fun w => ?_⟩
  have hh := (hf.2.2 w).mul (hg.2.2 w)
  simp only [hY,id_eq] at hh
  convert hh using 1

def StripTranslation (J : Finset ι) (R : ι → ℝ → Ω → Ω)
    (H : Ω → (ι → ℝ) → ℝ) : Prop :=
  BoundedTest (Function.uncurry H) ∧ ∀ i ∈ J, ∀ h w x,
    H (R i h w) x = H w (x + h • Pi.basisFun ℝ ι i)

theorem StripTranslation.section_moments (hh : StripTranslation J R H) (w : Ω) :
    TestMoments (normalVector ι) (H w) :=
  (hh.1.comp (measurable_const (a := w) |>.prodMk measurable_id)).moments _

theorem StripTranslation.mean (hh : StripTranslation J R H) (hi : i ∈ J) :
    DirectionalTest (R i) (fun w => ∫ x, H w x ∂normalVector ι)
      (fun w => normalFirst (H w) i) := by
  refine ⟨?_,boundedTest_integral hh.1 (testMoments_coordinate i),fun w => ?_⟩
  · simpa only [mul_one] using boundedTest_integral hh.1 (testMoments_const (P := normalVector ι) 1)
  simp_rw [hh.2 i hi]
  exact normalVector_basis_deriv (hh.section_moments w) i

theorem StripTranslation.first (hh : StripTranslation J R H) (hi : i ∈ J) (j : ι) :
    DirectionalTest (R i) (fun w => normalFirst (H w) j)
      (fun w => normalSecond (H w) i j) := by
  refine ⟨boundedTest_integral hh.1 (testMoments_coordinate j),
    boundedTest_integral hh.1 (testMoments_pairKernel i j),fun w => ?_⟩
  have he (h) : H (R i h w) = fun x => H w (x+h • Pi.basisFun ℝ ι i) := funext (hh.2 i hi h w)
  simp_rw [he]
  exact normalFirst_basis_deriv (hh.section_moments w) i j

theorem StripTranslation.second (hh : StripTranslation J R H) (hi : i ∈ J) (j k : ι) :
    DirectionalTest (R i) (fun w => normalSecond (H w) j k)
      (fun w => normalThird (H w) i j k) := by
  refine ⟨boundedTest_integral hh.1 (testMoments_pairKernel j k),
    boundedTest_integral hh.1 (testMoments_tripleKernel i j k),fun w => ?_⟩
  have he (h) : H (R i h w) = fun x => H w (x+h • Pi.basisFun ℝ ι i) := funext (hh.2 i hi h w)
  simp_rw [he]
  exact normalSecond_basis_deriv (hh.section_moments w) i j k

end FPP3
