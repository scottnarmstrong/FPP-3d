module

public import FPP3.Prism.GaussianProjection
public import FPP3.Prism.RedrawKernel
import Mathlib.Tactic.Linarith

/-!
# A uniform one-sided event for the linear terms

Requiring both independent projections to be negative with magnitude
at least the prescribed threshold costs the square of a fixed Gaussian
tail. This avoids combining the two vectors into a single normal.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Real Set

namespace FPP3

noncomputable def gaussianUnitTail : ℝ := (gaussianReal 0 1).real (Iic (-1))

theorem gaussianUnitTail_pos : 0 < gaussianUnitTail := by
  refine ENNReal.toReal_pos ?_ (measure_ne_top _ _)
  intro h
  have hh := gaussianReal_absolutelyContinuous' 0 (by norm_num : (1 : NNReal) ≠ 0) h
  rw [volume_Iic] at hh
  exact ENNReal.top_ne_zero hh

variable {ι : Type*} [Fintype ι] {S : Finset ι} {g : ι → ℝ} {a : ℝ}

def projectionEvent (S : Finset ι) (g : ι → ℝ) (a : ℝ) : Set (ι → ℝ) :=
  {x | ∑ i ∈ S, x i * g i ≤ -√a}

omit [Fintype ι] in
theorem measurable_projectionEvent (S : Finset ι) (g : ι → ℝ) (a : ℝ) :
    MeasurableSet (projectionEvent S g a) :=
  measurableSet_le (by fun_prop) measurable_const

theorem projection_probability (hg : a ≤ ∑ i ∈ S, g i ^ 2) :
    gaussianUnitTail ≤ (normalVector ι).real (projectionEvent S g a) := by
  let F := fun x : ι → ℝ => ∑ i ∈ S, x i * g i
  let G := fun z : ℝ => √(∑ i ∈ S, g i ^ 2) * z
  have hm : Measurable F := by unfold F; fun_prop
  have hn : Measurable G := by unfold G; fun_prop
  have he : (normalVector ι).real (projectionEvent S g a) =
      (gaussianReal 0 1).real (G ⁻¹' Iic (-√a)) := by
    change (normalVector ι).real (F ⁻¹' Iic (-√a)) = _
    rw [measureReal_def,measureReal_def,← Measure.map_apply hm measurableSet_Iic,
      ← Measure.map_apply hn measurableSet_Iic,strip_projection]
  rw [he]
  refine measureReal_mono ?_
  intro z hz
  change G z ≤ -√a
  refine (mul_le_mul_of_nonneg_left (mem_Iic.mp hz) (sqrt_nonneg _)).trans ?_
  rw [mul_neg_one]
  exact neg_le_neg (sqrt_le_sqrt hg)

theorem projection_pair_probability (hg : a ≤ ∑ i ∈ S, g i ^ 2) :
    gaussianUnitTail ^ 2 ≤ ((normalVector ι).prod (normalVector ι)).real
      (projectionEvent S g a ×ˢ projectionEvent S g a) := by
  rw [measureReal_prod_prod,sq]
  exact mul_self_le_mul_self gaussianUnitTail_pos.le (projection_probability hg)

end FPP3
