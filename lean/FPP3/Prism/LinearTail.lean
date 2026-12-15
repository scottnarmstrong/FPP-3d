module

public import FPP3.Prism.HeatDirection
public import FPP3.Prism.ResidualMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Splitting the mixed tail at a Gaussian observation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

noncomputable def linearTail (F : (ι → ℝ) → ℝ) (v : ι → ℝ) (u : ℝ) (x : ι → ℝ) : ℝ :=
  F x ^ 2 * min 1 (normalLinear v x ^ 2/u^2)

theorem linearTail_bounds (F : (ι → ℝ) → ℝ) (v : ι → ℝ) (u : ℝ) (x : ι → ℝ) :
    0 ≤ linearTail F v u x ∧ linearTail F v u x ≤ F x^2 := by
  unfold linearTail
  exact ⟨by positivity,mul_le_of_le_one_right (sq_nonneg _) (min_le_left _ _)⟩

theorem measurable_linearTail (hf : Measurable F) (v : ι → ℝ) (u : ℝ) :
    Measurable (linearTail F v u) := by
  unfold linearTail normalLinear
  fun_prop

theorem linearTail_integrable (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) (u : ℝ) :
    Integrable (linearTail F v u) (normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  refine (euclideanLipSq_memLp hL hf).integrable_sq.mono'
    (measurable_linearTail hm v u).aestronglyMeasurable (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (linearTail_bounds F v u x).1]
  exact (linearTail_bounds F v u x).2

theorem normalLinear_mixed (ht : 0 ≤ t) (ht' : t < 1) (v z y : ι → ℝ) :
    normalLinear v (normalMix (fun _ => √t) (fun _ => √(1-t)) z y) ^ 2 ≤ 2*(normalLinear v z^2 + normalLinear v y^2) := by
  have he : normalLinear v (normalMix (fun _ => √t) (fun _ => √(1-t)) z y) =
      √t * normalLinear v z + √(1-t) * normalLinear v y := by
    simp only [normalLinear,normalMix,Pi.add_apply,Pi.mul_apply,Finset.mul_sum,← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun _ _ => by ring
  have hx : (√t * normalLinear v z)^2 ≤ normalLinear v z^2 := by
    rw [mul_pow,sq_sqrt ht]
    exact mul_le_of_le_one_left (sq_nonneg _) ht'.le
  have hy : (√(1-t) * normalLinear v y)^2 ≤ normalLinear v y^2 := by
    rw [mul_pow,sq_sqrt (sub_nonneg.mpr ht'.le)]
    exact mul_le_of_le_one_left (sq_nonneg _) (sub_le_self _ ht)
  rw [he]
  linarith only [hx,hy,sq_nonneg (√t*normalLinear v z-√(1-t)*normalLinear v y)]

theorem linearTail_split {X Y A B C : ℝ} (h : A^2 ≤ 2*(B^2+C^2)) (u : ℝ) :
    X^2 * min 1 (A^2/u^2) ≤ 2 * (X-Y)^2 + (4/u^2)*(B^2*Y^2 + Y^2*C^2) := by
  have hl : 0 ≤ min 1 (A^2/u^2) := by positivity
  have hh : X^2 ≤ 2*(X-Y)^2 + 2*Y^2 := by linarith only [sq_nonneg (X-2*Y)]
  refine (mul_le_mul_of_nonneg_right hh hl).trans ?_
  rw [add_mul]
  refine add_le_add (mul_le_of_le_one_right (by positivity) (min_le_left _ _)) ?_
  have hi := (min_le_right 1 _).trans (div_le_div_of_nonneg_right h (sq_nonneg u))
  exact (mul_le_mul_of_nonneg_left hi (by positivity : 0 ≤ 2*Y^2)).trans_eq (by ring)

theorem linearTail_mix (ht : 0 ≤ t) (ht' : t < 1) (F : (ι → ℝ) → ℝ)
    (v : ι → ℝ) (u : ℝ) (z : (ι → ℝ) × (ι → ℝ)) :
    linearTail F v u (normalMix (fun _ => √t) (fun _ => √(1-t)) z.1 z.2) ≤
      2 * (normalResidual (fun _ => √t) (fun _ => √(1-t)) F z)^2 +
      (4/u^2) * ((normalLinear v z.1)^2 * (heatAverage t F z.1)^2 + (heatAverage t F z.1)^2 * (normalLinear v z.2)^2) :=
  linearTail_split (normalLinear_mixed ht ht' v z.1 z.2) u

end FPP3
