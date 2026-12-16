module

public import FPP3.Slow.CoverCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finding a normalized negative step by halving the admissible scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

theorem SlowCover.record (h : SlowCover ν η v A) (hν : ScaledModel ν ρ)
    (hA : 0 < A) (hi : stepSize i ≤ v)
    (hf : ¬ IsOs (ν : Measure RationalField) 1 (A/2*(stepSize i)^η)
      (fun X => |rationalOrigin i X|)) :
    let Q := A*(stepSize i)^η
    let W := √(stepSize i*Q)
    RecordModel (stretchLaw ν (sub_pos.mpr i.property) W Q) η := by
  intro Q W
  have ht := stepSize_pos i
  have hQ : 0 < Q := by unfold Q; positivity
  have hW : 0 < W := Real.sqrt_pos.mpr (mul_pos ht hQ)
  have he := h.stretch hν hA (sub_pos.mpr i.property) ((stepSize_rat i).trans_le hi) hW
    (by rw [stepSize_rat]; exact Real.sq_sqrt (mul_pos ht hQ).le)
  rw [stepSize_rat] at he
  refine ⟨he,?_⟩
  rw [stretch_originRay _ _ _ hQ,← originRay_translate hν.2.1 i.val.1,stretch_unit]
  rw [slow_origin_os hν.2.2.2.2.2.1 i (by positivity)] at hf
  have hh : (A/2*(stepSize i)^η)⁻¹ = 2/Q := by
    unfold Q
    rw [div_mul_eq_mul_div,inv_div]
  exact ((lt_of_not_ge hf).le.trans_eq (congrArg (originRay ν i) hh))

theorem slow_cover_record (hν : ScaledModel ν ρ)
    (hη : η < ρ) (hv : v ≤ 1) (hA : 0 < A)
    (h : SlowCover ν η v A) (hh : ¬ SlowCover ν η v (A/2)) :
    ∃ i : RationalStep, stepSize i ≤ v ∧
      (A/2)^(ρ-η)⁻¹ ≤ stepSize i ∧
      let Q := A*(stepSize i)^η
      let W := √(stepSize i*Q)
      RecordModel (stretchLaw ν (sub_pos.mpr i.property) W Q) η := by
  unfold SlowCover at hh
  push Not at hh
  obtain ⟨i,hi,hf⟩ := hh
  have hs := stepSize_pos i
  have hr := sub_pos.mpr hη
  refine ⟨i,hi,?_,h.record hν hA hi hf⟩
  have he : A/2 ≤ (stepSize i)^(ρ-η) := by
    by_contra! hlt
    rw [Real.rpow_sub hs,div_lt_iff₀ (by positivity)] at hlt
    exact hf ((hν.2.2.2.2.2.2.2 i (hi.trans hv)).mono_scale zero_le_one
      (Real.rpow_pos_of_pos hs _) hlt.le)
  exact (Real.rpow_le_rpow (by positivity) he (inv_pos.mpr hr).le).trans_eq
    (Real.rpow_rpow_inv hs.le hr.ne')

end FPP3
