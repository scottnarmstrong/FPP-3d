module

public import FPP3.Prism.NormalLength
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional profiles along the Gaussian correlation parameter
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

noncomputable def normalSlice (t : ℝ) (F : (ι → ℝ) → ℝ) (z x : ι → ℝ) : ℝ :=
  F (mixNormals (√t) (√(1-t)) z x)

omit [Fintype ι] in
theorem measurable_normalSlice (hf : Measurable F) (t : ℝ) :
    Measurable (Function.uncurry (normalSlice t F)) :=
  hf.comp (by unfold mixNormals; fun_prop)

theorem normalSlice_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 ≤ t) (ht' : t < 1) (z : ι → ℝ) :
    EuclideanLipSq L (normalSlice t F z) := by
  intro x y
  have hh := euclideanLipSq_affine hf (√t • z) (√(1-t)) x y
  rw [sq_sqrt (sub_nonneg.mpr ht'.le)] at hh
  exact hh.trans (mul_le_mul_of_nonneg_right
    (mul_le_of_le_one_right hL (sub_le_self 1 ht)) (Finset.sum_nonneg fun _ _ => sq_nonneg _))

omit [Fintype ι] in
theorem normalSlice_shift (ht' : t < 1) (F : (ι → ℝ) → ℝ) (h : ℝ) (z x v : ι → ℝ) :
    normalSlice t F z (v+(h/(1-t)) • x) =
      F (√t • z + (h/√(1-t)) • x + √(1-t) • v) := by
  have hu := sub_pos.mpr ht'
  have he : √(1-t) * (h/(1-t)) = h/√(1-t) := by
    field_simp
    rw [sq_sqrt hu.le]
  rw [normalSlice,mixNormals,smul_add,smul_smul,he,add_comm (√(1-t) • v),← add_assoc]

theorem normalSlice_scale_error (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ x, |F x| ≤ R) (ht' : t < 1) (hh : |h| < 1-t)
    (z x : ι → ℝ) :
    |(∫ v, F (√t • z + (h/√(1-t)) • x + √(1-t-(h/√(1-t))^2) • v) ∂normalVector ι) - (∫ v, normalSlice t F z (v+(h/(1-t)) • x) ∂normalVector ι)| ≤
      h^2 * (√L * normalLength ι / ((1-t)*√(1-t))) := by
  simp_rw [normalSlice_shift ht']
  refine (normal_scale_difference hL hf hr _ _ _).trans ?_
  exact (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (correlation_perturbation_scale ht' hh) (sqrt_nonneg L))
    (normalLength_nonneg ι)).trans_eq (by ring)

end FPP3
