module

public import FPP3.Slow.CoveredRecord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Subrecords of an arbitrary normalized limiting field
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

theorem slow_substep (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ c D γ : ℝ, 0 < c ∧ 0 < D ∧ 0 < γ ∧
      ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
      ∀ v : ℝ, 0 < v → v ≤ 1 →
      ∃ (u : ℚ) (hu : 0 < u) (W Q : ℝ), 0 < W ∧ 0 < Q ∧
        v^γ/D ≤ (u:ℝ) ∧ (u:ℝ) ≤ v ∧ c*(u:ℝ)^β ≤ Q ∧ Q ≤ 1 ∧ W^2 = (u:ℝ)*Q ∧
        RecordModel (stretchLaw ν hu W Q) (ρ/2) := by
  let η := ρ/2
  have hη : 0 < η := half_pos hρ
  have he : η < ρ := half_lt_self hρ
  have hb : η < β := by linarith only [he,hr,hβ]
  have hd := sub_pos.mpr hb
  have hf := sub_pos.mpr he
  obtain ⟨c,hc,hl⟩ := slow_cover_cost hρ (by linarith only [hr]) hη he.le hβ hb
  refine ⟨c,(2/c)^(ρ-η)⁻¹,(β-η)*(ρ-η)⁻¹,hc,by positivity,by positivity,?_⟩
  intro ν hν v hv hv'
  obtain ⟨A,hA,hA',hk,hg,hg'⟩ := slow_cover_minimum hν.1 he.le hv'
    (by positivity : 0 < c*v^(β-η)) (fun A => hl ν hν v A hv hv')
  obtain ⟨i,hi,hu,hm⟩ := slow_cover_record hν.1 he hv' hA hg hg'
  have ht := stepSize_pos i
  have ht' := hi.trans hv'
  let Q := A*(stepSize i)^η
  have hQ : 0 < Q := by unfold Q; positivity
  have hW := mul_pos ht hQ
  refine ⟨_,sub_pos.mpr i.property,_,Q,Real.sqrt_pos.mpr hW,hQ,?_,?_,?_,?_,?_,hm⟩
  · rw [stepSize_rat,Real.rpow_mul hv.le,← Real.div_rpow (by positivity) (by positivity)]
    refine (Real.rpow_le_rpow (by positivity) ?_ (inv_pos.mpr hf).le).trans hu
    rw [div_div_eq_mul_div]
    linarith only [hk]
  · rwa [stepSize_rat]
  · rw [stepSize_rat]
    have hh := (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow ht.le hi hd.le) hc.le).trans hk
    have hh' := mul_le_mul_of_nonneg_right hh (by positivity : 0 ≤ stepSize i ^ η)
    rw [mul_assoc,← Real.rpow_add ht,sub_add_cancel] at hh'
    exact hh'
  · exact (mul_le_of_le_one_left (by positivity : 0 ≤ (stepSize i)^η) hA').trans
      (Real.rpow_le_one ht.le ht' hη.le)
  rw [stepSize_rat]
  exact Real.sq_sqrt hW.le

end FPP3
