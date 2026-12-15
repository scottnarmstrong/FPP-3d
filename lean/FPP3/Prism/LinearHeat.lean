module

public import FPP3.Prism.HeatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Heat gradients of linear functions and their differences
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}

theorem normalLinear_lip (v : ι → ℝ) :
    EuclideanLipSq (∑ i, v i^2) (normalLinear v) := by
  intro x y
  simp only [normalLinear,← Finset.sum_sub_distrib,← sub_mul]
  rw [mul_comm]
  exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _

theorem normalFirst_linear (v : ι → ℝ) : normalFirst (normalLinear v) = v := by
  have hi : MemLp (normalLinear v) 2 (normalVector ι) := normal_projection_memLp v
  have hh := normalLinear_orthogonal hi v
  simp only [sub_self,zero_pow (by decide : 2 ≠ 0),integral_zero,normalLinear_square] at hh
  have hb := normalFirst_bessel hi
  rw [normalLinear_square] at hb
  have he : (∑ i, (normalFirst (normalLinear v) i-v i)^2) ≤ 0 := by
    have hu (i : ι) : (normalFirst (normalLinear v) i-v i)^2 =
        normalFirst (normalLinear v) i^2 - 2 * (normalFirst (normalLinear v) i * v i) + v i^2 := by ring
    simp only [hu,Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum]
    linarith only [hh,hb]
  funext i
  have hz := (Finset.single_le_sum (f := fun i => (normalFirst (normalLinear v) i-v i)^2)
    (fun _ _ => sq_nonneg _) (Finset.mem_univ i)).trans he
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp (le_antisymm hz (sq_nonneg _)))

theorem normalLinear_mix (a b : ℝ) (v x y : ι → ℝ) :
    normalLinear v (mixNormals a b x y) = a * normalLinear v x + b * normalLinear v y := by
  rw [normalLinear,normalLinear,normalLinear,Finset.mul_sum,Finset.mul_sum,
    ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun _ _ => by
    simp only [mixNormals,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring

theorem normalFirst_affine (hf : MemLp F 2 (normalVector ι)) (a b : ℝ) (i : ι) :
    normalFirst (fun x => a + b * F x) i = b * normalFirst F i := by
  have hi : Integrable (fun x => a * x i) (normalVector ι) :=
    (normal_coordinate_integrable i).const_mul _
  have hj : Integrable (fun x => b * (F x * x i)) (normalVector ι) :=
    (hf.integrable_mul (normal_coordinate_memLp i)).const_mul _
  simp only [normalFirst,add_mul,mul_assoc]
  rw [integral_add hi hj,integral_const_mul,integral_const_mul,normal_coordinate_zero,mul_zero,zero_add]

theorem heatSlope_linear (ht' : t < 1) (v z : ι → ℝ) :
    heatSlope t (normalLinear v) z = v := by
  have hl : 0 < √(1-t) := sqrt_pos_of_pos (sub_pos.mpr ht')
  have hs : normalSlice t (normalLinear v) z = fun y =>
      √t * normalLinear v z + √(1-t) * normalLinear v y := funext (normalLinear_mix _ _ v z)
  have hi : MemLp (normalLinear v) 2 (normalVector ι) := normal_projection_memLp v
  funext i
  rw [heatSlope,hs,normalFirst_affine hi,normalFirst_linear,mul_div_cancel_left₀ _ hl.ne']

theorem heatSlope_sub (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hR : 0 ≤ R) (hg : EuclideanLipSq R G) (z : ι → ℝ) (i : ι) :
    heatSlope t (fun x => F x-G x) z i = heatSlope t F z i - heatSlope t G z i := by
  have he : normalSlice t (fun x => F x-G x) z = fun x =>
      normalSlice t F z x-normalSlice t G z x := rfl
  rw [heatSlope,he,normalFirst_sub (euclideanLipSq_memLp hL (normalSlice_lip hL hf ht ht' z))
    (euclideanLipSq_memLp hR (normalSlice_lip hR hg ht ht' z)),sub_div]
  rfl

theorem heatSlope_zero (F : (ι → ℝ) → ℝ) (z : ι → ℝ) :
    heatSlope 0 F z = normalFirst F := by
  have he : normalSlice 0 F z = F := by funext x; simp [normalSlice,mixNormals]
  funext i
  simp [heatSlope,he]

end FPP3
