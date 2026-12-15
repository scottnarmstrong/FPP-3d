module

public import FPP3.Braids.LipschitzGuides
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Distance and separation estimates for affine segments
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z x' y' : BraidSpace}
    {W Q η L₀ D₄ J σ : ℝ} {Φ : Bool → ℚ → BraidSpace} {x₀ y₀ z₀ : Bool → BraidSpace}


noncomputable def guideBlend (x y : BraidSpace) (u : ℝ) : BraidSpace :=
  (1-u) • x + u • y

theorem guideBlend_zero (x y : BraidSpace) : guideBlend x y 0 = x := by simp [guideBlend]

theorem guideBlend_one (x y : BraidSpace) : guideBlend x y 1 = y := by simp [guideBlend]

theorem guideBlend_distance (x y : BraidSpace) (h : u ≤ v) :
    dist (guideBlend x y u) (guideBlend x y v) = (v-u)*dist x y := by
  have he : guideBlend x y u - guideBlend x y v = (v-u) • (x-y) := by
    rw [guideBlend,guideBlend,add_sub_add_comm,← sub_smul,← sub_smul,
      show 1-u-(1-v) = v-u by ring, show u-v = -(v-u) by ring, neg_smul,smul_sub]
    abel
  rw [dist_eq_norm,dist_eq_norm,he,norm_smul,Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr h)]

theorem guideBlend_range (hx : dist x z ≤ R) (hy : dist y z ≤ R)
    (hu : 0 ≤ u) (hu' : u ≤ 1) : dist (guideBlend x y u) z ≤ R := by
  have he : guideBlend x y u - z = (1-u) • (x-z) + u • (y-z) := by
    rw [guideBlend,smul_sub,smul_sub,sub_smul,one_smul,sub_smul,one_smul]
    abel
  rw [dist_eq_norm,he]
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,
    abs_of_nonneg (sub_nonneg.mpr hu'),abs_of_nonneg hu,← dist_eq_norm,← dist_eq_norm]
  linarith only [mul_le_mul_of_nonneg_left hx (sub_nonneg.mpr hu'),
    mul_le_mul_of_nonneg_left hy hu]

theorem guideBlend_separation (hx : σ ≤ dist x x') (hy : σ ≤ dist y y')
    (hi : 0 ≤ ⟪x-x',y-y'⟫) (hu : 0 ≤ u) (hu' : u ≤ 1) :
    σ/2 ≤ dist (guideBlend x y u) (guideBlend x' y' u) := by
  have he : guideBlend x y u - guideBlend x' y' u =
      (1-u) • (x-x') + u • (y-y') := by
    rw [guideBlend,guideBlend,add_sub_add_comm,smul_sub,smul_sub]
  rw [dist_eq_norm,he]
  let a := (1-u) • (x-x')
  let b := u • (y-y')
  have hi' : 0 ≤ ⟪a,b⟫ := by
    unfold a b
    rw [real_inner_smul_left,real_inner_smul_right]
    exact mul_nonneg (sub_nonneg.mpr hu') (mul_nonneg hu hi)
  have hl : ‖a‖ ≤ ‖a+b‖ := by
    nlinarith only [norm_add_sq_real a b,hi',sq_nonneg ‖b‖,norm_nonneg (a+b),norm_nonneg a]
  have hr : ‖b‖ ≤ ‖a+b‖ := by
    nlinarith only [norm_add_sq_real a b,hi',sq_nonneg ‖a‖,norm_nonneg (a+b),norm_nonneg b]
  have ha : (1-u)*σ ≤ ‖a‖ := by
    unfold a
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr hu'),← dist_eq_norm]
    exact mul_le_mul_of_nonneg_left hx (sub_nonneg.mpr hu')
  have hb : u*σ ≤ ‖b‖ := by
    unfold b
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg hu,← dist_eq_norm]
    exact mul_le_mul_of_nonneg_left hy hu
  change _ ≤ ‖a+b‖
  linarith only [ha,hb,hl,hr]

end FPP3
