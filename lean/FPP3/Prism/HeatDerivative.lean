module

public import FPP3.Prism.HeatTransfer
public import FPP3.Prism.CorrelationDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Line derivatives of the Gaussian heat average
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {l r : ι → ℝ}

noncomputable def heatAverage (t : ℝ) (F : (ι → ℝ) → ℝ) :=
  normalAverage (fun _ => √t) (fun _ => √(1-t)) F

theorem heatAverage_apply (t : ℝ) (F : (ι → ℝ) → ℝ) (z : ι → ℝ) :
    heatAverage t F z = ∫ y, normalSlice t F z y ∂normalVector ι := rfl

theorem heatAverage_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1) :
    EuclideanLipSq L (heatAverage t F) :=
  normalAverage_lip_le (fun _ => by rw [sq_sqrt ht,sq_sqrt (sub_nonneg.mpr ht'.le)]; ring) hL hf

omit [Fintype ι] in
theorem normalSlice_translate (ht' : t < 1) (F : (ι → ℝ) → ℝ)
    (z v x : ι → ℝ) (h : ℝ) :
    normalSlice t F (z + h • v) x =
      normalSlice t F z (x + (h * √t / √(1-t)) • v) := by
  have hh : √(1-t) * (h * √t / √(1-t)) = √t * h := by
    have hu := sub_pos.mpr ht'
    field_simp
  rw [normalSlice,normalSlice,mixNormals,mixNormals,smul_add,smul_add,smul_smul,smul_smul,hh]
  rw [add_assoc,add_comm ((√t * h) • v)]

theorem heatAverage_hasLineDerivAt (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (z v : ι → ℝ) :
    HasLineDerivAt ℝ (heatAverage t F) (√t * ∑ i, heatSlope t F z i * v i) z v := by
  let C := (√L + √((π/2)^2*L)) * (√t/√(1-t))^2 * ∑ i, v i^2
  refine hasDerivAt_of_quadratic_bound (f := fun h : ℝ => heatAverage t F (z+h • v)) (t := 0)
    (K := C) zero_lt_one fun h _ => ?_
  rw [zero_add,zero_smul,add_zero,heatAverage_apply,heatAverage_apply]
  simp_rw [normalSlice_translate ht' F z v]
  have hh := normal_global_linear hL (normalSlice_lip hL hf ht ht' z)
    ((h * √t / √(1-t)) • v)
  have he : (∑ i, normalFirst (normalSlice t F z) i * ((h * √t / √(1-t)) • v) i) =
      h * (√t * ∑ i, heatSlope t F z i * v i) := by
    rw [Finset.mul_sum,Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by
      rw [Pi.smul_apply,smul_eq_mul,heatSlope]; ring
  rw [he] at hh
  refine hh.trans_eq ?_
  simp only [Pi.smul_apply,smul_eq_mul,mul_pow,← Finset.mul_sum,C]
  ring

theorem heatAverage_coordinate (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (l r x : ι → ℝ) (hy : DifferentiableAt ℝ (fun y => heatAverage t F (normalMix l r x y)) y) (i : ι) :
    coordinateGradient (fun y => heatAverage t F (normalMix l r x y)) y i =
      √t * (heatSlope t F (normalMix l r x y) i * r i) := by
  classical
  let v := Pi.basisFun ℝ ι i
  have hh : HasLineDerivAt ℝ (fun y => heatAverage t F (normalMix l r x y))
      (√t * ∑ j, heatSlope t F (normalMix l r x y) j * (r*v) j) y v := by
    unfold HasLineDerivAt
    have he (h : ℝ) : normalMix l r x (y+h • v) = normalMix l r x y + h • (r*v) := by
      funext j
      simp only [normalMix,Pi.add_apply,Pi.mul_apply,Pi.smul_apply,smul_eq_mul]
      ring
    simp_rw [he]
    exact heatAverage_hasLineDerivAt hL hf ht ht' (normalMix l r x y) (r*v)
  have hz := (hy.hasFDerivAt.hasLineDerivAt v).unique hh
  simpa [coordinateGradient,v,Pi.basisFun_apply,Pi.single_apply] using hz

end FPP3
