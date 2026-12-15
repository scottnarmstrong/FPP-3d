module

public import FPP3.Braids.ScaledClosure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transport of cell maxima back to short steps
-/

@[expose] public section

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

noncomputable def powerShift (ρ : ℝ) (i : RationalStep) (X : RationalField) : RationalField :=
  stretchField (sub_pos.mpr i.property) (scaleRadius (stepSize i) ρ) ((stepSize i)^ρ)
    (translateRational i.val.1 0 X)

noncomputable def powerLaw (ρ : ℝ) (i : RationalStep) (ν : ProbabilityMeasure RationalField) :
    ProbabilityMeasure RationalField :=
  stretchLaw ν (sub_pos.mpr i.property) (scaleRadius (stepSize i) ρ) ((stepSize i)^ρ)

theorem powerShift_preserves (h : ScaledModel ν ρ) (i : RationalStep) :
    MeasurePreserving (powerShift ρ i) (ν : Measure RationalField)
      (powerLaw ρ i ν : Measure RationalField) :=
  (stretch_preserving ν (sub_pos.mpr i.property) _ _).comp (h.2.1 i.val.1 0)

theorem powerLaw_scaled (h : ScaledModel ν ρ) (hi : stepSize i ≤ 1) :
    ScaledModel (powerLaw ρ i ν) ρ := by
  have hh := h.shrink (sub_pos.mpr i.property) ((stepSize_rat i).trans_le hi)
  rwa [stepSize_rat] at hh

theorem powerShift_correction (i : RationalStep) (ρ : ℝ) (X : RationalField)
    (x y : BraidSpace) : rationalCorrection unitStep (powerShift ρ i X) (x,y) =
      rationalCorrection i X (scaleRadius (stepSize i) ρ • x,scaleRadius (stepSize i) ρ • y) /
        (stepSize i)^ρ := by
  let j := stretchStep (sub_pos.mpr i.property) unitStep
  have he : stepSize j = stepSize i := by
    have h₁ : stepSize unitStep = 1 := by simp [stepSize,unitStep,rationalStep,stepStart,stepEnd]
    simp only [j,stretchStep_size,stepSize_rat,h₁,mul_one]
  have hs := stepSize_pos i
  have hU := scaleRadius_sq hs ρ
  have ht := stepSize_rat i
  rw [powerShift,stretch_correction _ (scaleRadius_pos hs ρ) (Real.rpow_pos_of_pos hs ρ)
    (hU.trans (by rw [ht]))]
  simp only [rationalCorrection,translateRational,translatePair,add_zero,stretch_unit,j] at he ⊢
  rw [he]
  rfl

theorem powerShift_cell (i : RationalStep) (ρ : ℝ) (X : RationalField) :
    cellMaximum i 0 0 (scaleRadius (stepSize i) ρ) X / (stepSize i)^ρ ≤
      cellMaximum unitStep 0 0 1 (powerShift ρ i X) := by
  let W := scaleRadius (stepSize i) ρ
  have hs := stepSize_pos i
  have hW : 0 < W := scaleRadius_pos hs ρ
  obtain ⟨x,y,hx,hy,he⟩ := cellMaximum_attained i 0 0 hW.le X
  have hm (x : BraidSpace) (hx : dist x 0 ≤ W) : dist (W⁻¹ • x) 0 ≤ 1 := by
    rw [dist_zero_right,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hW),
      ← div_eq_inv_mul,div_le_one hW,← dist_zero_right]
    exact hx
  have hh := le_cellMaximum unitStep (powerShift ρ i X) (hm x hx) (hm y hy)
  rw [powerShift_correction,smul_inv_smul₀ hW.ne',smul_inv_smul₀ hW.ne',
    abs_div,abs_of_pos (Real.rpow_pos_of_pos hs ρ)] at hh
  exact (congrArg (fun z => z / (stepSize i)^ρ) he).trans_le hh

end FPP3
