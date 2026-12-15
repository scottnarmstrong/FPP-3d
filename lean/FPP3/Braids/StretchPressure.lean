module

public import FPP3.Braids.StretchSymmetry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transport of the full jump pressure under arbitrary positive changes of units
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem stretch_cube (hW : 0 < W) (hx : x ∈ labelCube r k') :
    W • x ∈ labelCube (W*r) k' := by
  intro i
  rw [PiLp.smul_apply,smul_eq_mul,mul_assoc,← mul_sub,abs_mul,abs_of_pos hW,mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (hx i) hW.le

theorem shrink_cube (hW : 0 < W) (hx : x ∈ labelCube (W*r) k') :
    W⁻¹ • x ∈ labelCube r k' := by
  simpa only [inv_mul_cancel_left₀ hW.ne'] using stretch_cube (inv_pos.mpr hW) hx

theorem stretch_minimum (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (i : RationalStep) (hr : 0 < r) (k : BraidLabel) (X : RationalField) :
    jumpMinimum i r k (stretchField hu W Q X) =
    jumpMinimum (stretchStep hu i) (W*r) k X / Q := by
  have hw := (mul_pos hW hr).le
  apply le_antisymm
  · obtain ⟨x,y,hxy,he⟩ := jumpMinimum_attained (stretchStep hu i) hw k X
    have hh := jumpMinimum_le i hr.le (stretchField hu W Q X)
      (show (W⁻¹ • x,W⁻¹ • y) ∈ jumpCells r k from
        ⟨shrink_cube hW hxy.1,shrink_cube hW hxy.2⟩)
    rwa [stretchField_eval,smul_inv_smul₀ hW.ne',smul_inv_smul₀ hW.ne',← he] at hh
  · obtain ⟨x,y,hxy,he⟩ := jumpMinimum_attained i hr.le k (stretchField hu W Q X)
    rw [he,stretchField_eval]
    exact div_le_div_of_nonneg_right
      (jumpMinimum_le _ hw _ ⟨stretch_cube hW hxy.1,stretch_cube hW hxy.2⟩) hQ.le

theorem stretch_reward (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (i : RationalStep) (hr : 0 < r) (R : ℝ) (k : BraidLabel) (X : RationalField) :
    jumpReward i r R k (stretchField hu W Q X) =
    jumpReward (stretchStep hu i) (W*r) (R/Q) k X := by
  rw [jumpReward,jumpReward,stretch_minimum hu hW hQ i hr]
  congr 1
  ring

theorem stretch_mean (ν : ProbabilityMeasure RationalField)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (i : RationalStep) (hr : 0 < r) (R : ℝ) :
    jumpMean (stretchLaw ν hu W Q) i r R = jumpMean ν (stretchStep hu i) (W*r) (R/Q) := by
  funext k
  have ht := stretch_preserving ν hu W Q
  have hh := integral_map (μ := (ν : Measure RationalField)) ht.measurable.aemeasurable
    (jumpReward_continuous i hr.le R k).measurable.aestronglyMeasurable
  simp only [ht.map_eq,stretch_reward hu hW hQ i hr] at hh
  exact hh

theorem stretch_pressure (hp : RationalPressure ν) (hu : 0 < u)
    (hW : 0 < W) (hQ : 0 < Q) : RationalPressure (stretchLaw ν hu W Q) := by
  intro i r R hr hR
  obtain ⟨hi,hs,hh⟩ := hp (stretchStep hu i) _ _ (mul_pos hW hr) (div_pos hR hQ)
  rw [stretch_mean ν hu hW hQ i hr R]
  refine ⟨?_,hs,hh⟩
  intro k
  apply ((stretch_preserving ν hu W Q).integrable_comp
    (jumpReward_continuous i hr.le R k).measurable.aestronglyMeasurable).mp
  simpa only [Function.comp_def,stretch_reward hu hW hQ i hr] using hi k

end FPP3
