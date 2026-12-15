module

public import FPP3.Braids.PowerCell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All exponential parameters at the intrinsic correction scale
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}

theorem power_cell_bound (h : ScaledModel ν ρ) (hi : stepSize i ≤ 1) (hR : 0 < R)
    (hh : UniformCellBound ρ 1 1 1 R K) :
    CellBound ν i (scaleRadius (stepSize i) ρ) (R/(stepSize i)^ρ) K := by
  have ht := stepSize_pos i
  have hs : stepSize unitStep ∈ Icc 1 1 := by simp [stepSize,stepEnd,stepStart,unitStep,rationalStep]
  have hg := hh _ (powerLaw_scaled h hi) _ hs 0 0
  have he := hg.pullback (powerShift_preserves h i)
    (expCell_continuous unitStep 0 0 1 R).measurable
  refine affine_cell_bound h.2.1 h.2.2.1 (scaleRadius_pos ht ρ).le (by positivity)
    (he.mono (expCell_continuous _ _ _ _ _).measurable (expCell_nonneg _ _ _ _ _)
      (ae_of_all _ fun X => exp_le_exp.mpr ?_))
  rw [div_mul_eq_mul_div, mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (powerShift_cell i ρ X) hR.le

theorem normalized_cell_moment (hρ : 0 < ρ) (hr : ρ ≤ 1) (ht : 0 < t)
    (hR : 0 < R) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ i, stepSize i ≤ t →
        CellBound ν i (scaleRadius (stepSize i) ρ) (R/(stepSize i)^ρ) K := by
  obtain ⟨K,hK,hh⟩ := uniform_cell_moment hρ hr zero_lt_one zero_lt_one hR zero_le_one
  obtain ⟨B,hB,hb⟩ := uniform_cell_moment hρ hr zero_lt_one ht hR (scaleRadius_pos ht ρ).le
  refine ⟨max K B,hK.trans (le_max_left _ _),?_⟩
  intro ν hν i hi p q
  rcases le_total (stepSize i) 1 with he | he
  · exact (power_cell_bound hν he hR hh p q).enlarge (le_max_left _ _)
  have hs := stepSize_pos i
  have hu : R/(stepSize i)^ρ ≤ R :=
    div_le_self hR.le (Real.one_le_rpow he hρ.le)
  have hg : scaleRadius (stepSize i) ρ ≤ scaleRadius t ρ :=
    Real.rpow_le_rpow hs.le hi (by positivity)
  exact ((hb _ hν i ⟨he,hi⟩ p q).mono (expCell_continuous _ _ _ _ _).measurable
    (expCell_nonneg _ _ _ _ _) (ae_of_all _ (expCell_mono i p q
      (scaleRadius_pos hs ρ).le hg (by positivity) hu))).enlarge (le_max_right _ _)

end FPP3
