module

public import FPP3.Slow.SlowLaw
public import FPP3.Slow.SlowCellMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From the fixed-power cell estimate to regular paths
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

theorem SlowCellMoments.tail (h : SlowCellMoments ν ρ) :
    ∃ C : ℝ, 0 < C ∧ StepTail ν ρ ((2:ℝ)/3) C := by
  obtain ⟨C,hC,hh⟩ := h
  refine ⟨C,hC,?_⟩
  intro i hi p q a ha
  have hs := stepSize_pos i
  have h₁ := measure_ge_le_of_isOs (hh i hi p q) zero_lt_one (by positivity) ha
  rwa [Real.rpow_one] at h₁

theorem slow_unit_control (hρ : 0 < ρ) (hcell : SlowCellMoments ν ρ)
    (ht : RationalTimeContinuous ν)
    (hc : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) :
    ∃ C : ℝ, 0 < C ∧ ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ o : ℚ, ∃ v : ℝ, 0 ≤ v ∧ RationalInterpolation X o ρ C v := by
  obtain ⟨C,hC,hh⟩ := hcell.tail
  refine ⟨C,hC,ae_all_iff.mpr fun o => ?_⟩
  rw [ae_iff,← measureReal_eq_zero_iff]
  refine le_antisymm ?_ measureReal_nonneg
  have he : Tendsto (fun v : ℝ => 5000*exp (-v)) atTop (𝓝 0) := by
    simpa only [mul_zero, Function.comp_def] using
      (Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot).const_mul (5000:ℝ)
  refine ge_of_tendsto he ?_
  filter_upwards [eventually_ge_atTop (0:ℝ)] with v hv
  refine (measureReal_mono ?_).trans (rational_interpolation_tail hh ht hc hρ
    (by norm_num) hC.le o hv)
  exact fun _ hx hi => hx ⟨v,hv,hi⟩

theorem slow_regularity (hρ : 0 < ρ) (hcell : SlowCellMoments ν ρ)
    (ht : RationalTimeContinuous ν)
    (hc : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) :
    ∀ᵐ X ∂(ν : Measure RationalField), RegularField X := by
  obtain ⟨C,hC,hh⟩ := slow_unit_control hρ hcell ht hc
  filter_upwards [hh,hc] with X hX hcomp
  refine ⟨hcomp,global_envelope hcomp ?_,global_small_correction ?_⟩
  · intro o
    obtain ⟨v,hv,hi⟩ := hX o
    have he := interpolationFactor_nonneg hρ hC.le
    exact ⟨_,by positivity,rational_linear_envelope hρ hC.le hv hi⟩
  intro o
  obtain ⟨v,_,hi⟩ := hX o
  exact hi.small hρ

theorem slow_origin_mean
    (hN : ∀ (m : ℚ) (hm : 0 < m),
      0 ≤ ∫ X, rationalOrigin (rationalStep 0 m hm) X ∂(ν : Measure RationalField))
    (ht : RationalStationary ν)
    (i : RationalStep) : 0 ≤ ∫ X, rationalOrigin i X ∂(ν : Measure RationalField) := by
  let j := rationalStep 0 (i.val.2-i.val.1) (sub_pos.mpr i.property)
  have he : translateStep i.val.1 j = i := by
    apply Subtype.ext
    exact Prod.ext (zero_add _) (sub_add_cancel _ _)
  have hh := integral_map (μ := (ν : Measure RationalField)) (ht i.val.1 0).measurable.aemeasurable
    (rationalOrigin_continuous j).measurable.aestronglyMeasurable
  simp only [(ht i.val.1 0).map_eq,origin_translate,he] at hh
  exact (hN _ (sub_pos.mpr i.property)).trans_eq hh

end FPP3
