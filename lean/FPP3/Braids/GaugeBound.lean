module

public import FPP3.Braids.OriginGauge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Scale normalization and the original one-third envelope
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

open IsotropicVariance.Cited

theorem originGauge_le_iff_os (hν : MomentLimit ν) (i : RationalStep) (hs : 0 < s) :
    originGauge ν i ≤ s ↔ IsOs (ν : Measure RationalField) 1 s (fun X => |rationalOrigin i X|) := by
  have hh : Integrable (fun X => exp (|rationalOrigin i X| / s)) (ν : Measure RationalField) := by
    simpa only [div_eq_inv_mul] using hν.2.integrable i (inv_pos.mpr hs)
  rw [originGauge_le_iff hν i hs,IsOs,and_iff_right (rationalOrigin_continuous i).abs.measurable.aemeasurable]
  simp only [show ∀ z : ℝ, max |z| 0 = |z| from fun z => max_eq_left (abs_nonneg z),Real.rpow_one]
  rw [← ofReal_integral_eq_lintegral_ofReal hh (ae_of_all _ fun _ => (exp_pos _).le)]
  have he : ENNReal.ofReal 2 = 2 := by norm_num
  exact ⟨fun h => (ENNReal.ofReal_le_ofReal h).trans_eq he,
    fun h => (ENNReal.ofReal_le_ofReal_iff (by norm_num : (0:ℝ) ≤ 2)).mp (h.trans_eq he.symm)⟩

theorem origin_le_cellMaximum (i : RationalStep) (hr : 0 ≤ r) (X : RationalField) :
    |rationalOrigin i X| ≤ cellMaximum i 0 0 r X := by
  have hh := le_cellMaximum i X ((dist_self (0:BraidSpace)).le.trans hr)
    ((dist_self (0:BraidSpace)).le.trans hr)
  change |X i (0,0)| ≤ _
  simpa only [rationalCorrection,kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),
    zero_div,sub_zero] using hh


theorem originGauge_upper (hν : MomentLimit ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ i, stepSize i ≤ 1 → originGauge ν i ≤ C * (stepSize i)^((1:ℝ)/3) := by
  obtain ⟨C,hC,hh⟩ := hν.1.1.2.1
  refine ⟨C,hC,?_⟩
  intro i hi
  have ht := stepSize_pos i
  have he : 0 < C * (stepSize i)^((1:ℝ)/3) := by positivity
  apply (originGauge_le_iff_os hν i he).mpr
  exact (hh i hi 0 0).mono zero_le_one he (rationalOrigin_continuous i).abs.measurable.aemeasurable
    (ae_of_all _ (origin_le_cellMaximum i (by positivity)))

theorem originRay_translate (ht : RationalStationary ν) (a : ℚ) (i : RationalStep) (R : ℝ) :
    originRay ν (translateStep a i) R = originRay ν i R := by
  have hh := integral_map (μ := (ν : Measure RationalField)) (ht a 0).measurable.aemeasurable
    (origin_exp_continuous i R).measurable.aestronglyMeasurable
  simp only [(ht a 0).map_eq,origin_translate] at hh
  exact hh.symm

theorem originGauge_translate (ht : RationalStationary ν) (a : ℚ) (i : RationalStep) :
    originGauge ν (translateStep a i) = originGauge ν i := by
  simp only [originGauge,← originRay_eq,originRay_translate ht]

end FPP3
