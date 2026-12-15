module

public import FPP3.Prism.UniformDerivative
public import FPP3.Prism.SteinCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dominating the likelihood of an infinitesimal coordinate translation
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


theorem testMoments_exp_coordinate (i : ι) (r : ℝ) :
    TestMoments (normalVector ι) (fun x => exp (r*x i)) := by
  refine ⟨by fun_prop, fun n => ?_⟩
  have hh := euclideanLipSq_exp (linearNormSq_nonneg (Pi.basisFun ℝ ι i))
    (normalLinear_lip _) (n*r)
  simpa only [normalLinear_basis,mul_assoc,exp_nat_mul] using hh

theorem uniform_coordinate_tilt (i : ι) :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1) (fun h x => exp (h*x i - h^2/2)) := by
  refine ⟨fun _ => by fun_prop,_,(testMoments_exp_coordinate i 1).add
    (testMoments_exp_coordinate i (-1)),fun h hh x => ?_⟩
  rw [abs_of_pos (exp_pos _)]
  have he : exp (h*x i - h^2/2) ≤ exp |x i| := by
    refine exp_le_exp.mpr ((sub_le_self _ (by positivity)).trans ?_)
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg _) (abs_lt.mpr hh).le
  refine he.trans ?_
  rcases le_total 0 (x i) with h|h
  · rw [abs_of_nonneg h,one_mul]
    exact le_add_of_nonneg_right (exp_pos _).le
  rw [abs_of_nonpos h,neg_one_mul]
  exact le_add_of_nonneg_left (exp_pos _).le

theorem uniform_shift_parameter (ι : Type*) [Fintype ι] :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1) (fun h _ => h) :=
  uniformTest_bound (fun _ => measurable_const) (fun _ hh _ => (abs_lt.mpr hh).le)

theorem uniform_shift_coordinate (i j : ι) :
    UniformTest (normalVector ι) (Ioo (-1 : ℝ) 1) (fun h x => (x - h • Pi.basisFun ℝ ι i) j) := by
  simp only [Pi.sub_apply,Pi.smul_apply,smul_eq_mul]
  exact ((testMoments_coordinate j).uniform _).sub ((uniform_shift_parameter ι).mul_const _)

theorem normalTilt_coordinate (i : ι) (h : ℝ) (x : ι → ℝ) :
    normalTilt (h • Pi.basisFun ℝ ι i) x = exp (h*x i - h^2/2) := by
  classical
  have hz : (∑ j, (h • Pi.basisFun ℝ ι i) j ^ 2) = h^2 := by
    simp [Pi.basisFun_apply,Pi.single_apply,mul_ite]
  rw [normalTilt,hz]
  exact congrArg (fun y => exp (y - h^2/2)) (normalLinear_direction h i x)

end FPP3
