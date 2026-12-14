module

public import FPP3.Prism.GaussianRotation
import Mathlib.Tactic.Ring

/-!
# Projection of a standard Gaussian vector

A direct characteristic function calculation allows arbitrary real
coefficients, including a zero vector and an empty index set.
-/

public section

open MeasureTheory ProbabilityTheory Real Set

namespace FPP3

variable {ι : Type*} [Fintype ι]

theorem real_normal_dual (L : StrongDual ℝ ℝ) :
    charFunDual (gaussianReal 0 1) L = Complex.exp (-(↑(L 1 ^ 2) : ℂ) / 2) := by
  rw [charFunDual_eq_charFun_map_one, gaussianReal_map_continuousLinearMap, charFun_gaussianReal]
  simp [Real.coe_toNNReal _ (sq_nonneg _), neg_div]

theorem normal_projection (g : ι → ℝ) :
    (normalVector ι).map (fun x => ∑ i, x i * g i) =
      (gaussianReal 0 1).map (fun z => √(∑ i, g i ^ 2) * z) := by
  classical
  let F : (ι → ℝ) →L[ℝ] ℝ :=
    { toFun := fun x => ∑ i, x i * g i
      map_add' := by intro x y; simp [add_mul,Finset.sum_add_distrib]
      map_smul' := by intro t x; simp [Finset.mul_sum,mul_assoc]
      cont := by fun_prop }
  let G : ℝ →L[ℝ] ℝ := √(∑ i, g i ^ 2) • ContinuousLinearMap.id ℝ ℝ
  change Measure.map F _ = Measure.map G _
  apply Measure.ext_of_charFunDual
  funext L
  rw [charFunDual_map,charFunDual_map,normalVector,charFunDual_pi,real_normal_dual]
  simp_rw [real_normal_dual, ← Complex.exp_sum]
  have hi (i : ι) : F (Pi.single i 1) = g i := by
    change (∑ j, ((Pi.single i 1 : ι → ℝ) j) * g j) = _
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ hj
      simp [hj]
    simp
  have he (x : ℝ) : L x = x * L 1 := by
    simpa using L.map_smul x (1 : ℝ)
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.single_apply, hi]
  have hg : G 1 = √(∑ i, g i ^ 2) := by simp [G]
  rw [hg, he (√_),mul_pow,sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _),Finset.sum_mul]
  simp only [Complex.ofReal_sum,← Finset.sum_neg_distrib,Finset.sum_div]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [he (g i),mul_pow]

theorem strip_projection (S : Finset ι) (g : ι → ℝ) :
    (normalVector ι).map (fun x => ∑ i ∈ S, x i * g i) =
      (gaussianReal 0 1).map (fun z => √(∑ i ∈ S, g i ^ 2) * z) := by
  classical
  let h := fun i => if i ∈ S then g i else 0
  have he (x : ι → ℝ) (i) : x i * h i = if i ∈ S then x i * g i else 0 := by
    by_cases hi : i ∈ S <;> simp [h,hi]
  have hh (i) : h i ^ 2 = if i ∈ S then g i ^ 2 else 0 := by
    by_cases hi : i ∈ S <;> simp [h,hi]
  simpa only [he,hh,Finset.sum_ite_mem,Finset.univ_inter] using normal_projection h

end FPP3
