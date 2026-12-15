module

public import FPP3.Braids.StretchRegularity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The law in the units of a rational subinterval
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

open IsotropicVariance.Cited

def ScaledModel (ν : ProbabilityMeasure RationalField) (ρ : ℝ) : Prop :=
  (∀ᵐ X ∂(ν : Measure RationalField), RegularField X) ∧
  RationalStationary ν ∧ RationalShearInvariant ν ∧ RationalIndependent ν ∧
  RationalPressure ν ∧ OriginMoments ν ∧
  (∀ i, 0 ≤ ∫ X, rationalOrigin i X ∂(ν : Measure RationalField)) ∧
  ∀ i, stepSize i ≤ 1 → IsOs (ν : Measure RationalField) 1
    ((stepSize i)^ρ) (fun X => |rationalOrigin i X|)

theorem stretch_originRay (ν : ProbabilityMeasure RationalField) (hu : 0 < u)
    (W : ℝ) (hQ : 0 < Q) (i : RationalStep) (R : ℝ) :
    originRay (stretchLaw ν hu W Q) i R = originRay ν (stretchStep hu i) (R/Q) := by
  have ht := stretch_preserving ν hu W Q
  have hh := integral_map (μ := (ν : Measure RationalField)) ht.measurable.aemeasurable
    (origin_exp_continuous i R).measurable.aestronglyMeasurable
  simpa only [originRay,ht.map_eq,stretch_origin,abs_div,abs_of_pos hQ,← mul_div_assoc,
    div_mul_eq_mul_div] using hh


theorem stretch_origin_moments (hν : OriginMoments ν) (hu : 0 < u) (W : ℝ) (hQ : 0 < Q) :
    OriginMoments (stretchLaw ν hu W Q) := by
  intro c d R hc hd hR
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  obtain ⟨K,hK,hh⟩ := hν _ _ _ (mul_pos hu' hc) (mul_pos hu' hd) (div_pos hR hQ)
  refine ⟨K,hK,?_⟩
  intro i hi
  have hs : stepSize (stretchStep hu i) ∈ Icc ((u:ℝ)*c) ((u:ℝ)*d) := by
    rw [stretchStep_size]
    exact ⟨mul_le_mul_of_nonneg_left hi.1 hu'.le,mul_le_mul_of_nonneg_left hi.2 hu'.le⟩
  obtain ⟨ht,he⟩ := hh _ hs
  refine ⟨?_,(stretch_originRay ν hu W hQ i R).trans_le he⟩
  apply ((stretch_preserving ν hu W Q).integrable_comp
    (origin_exp_continuous i R).measurable.aestronglyMeasurable).mp
  simpa only [Function.comp_def,stretch_origin,abs_div,abs_of_pos hQ,← mul_div_assoc,
    div_mul_eq_mul_div] using ht

theorem stretch_origin_mean (hν : CriticalLimit ν) (hu : 0 < u) (W : ℝ) (hQ : 0 < Q)
    (i : RationalStep) :
    0 ≤ ∫ X, rationalOrigin i X ∂(stretchLaw ν hu W Q : Measure RationalField) := by
  have ht := stretch_preserving ν hu W Q
  have hh := integral_map (μ := (ν : Measure RationalField)) ht.measurable.aemeasurable
    (rationalOrigin_continuous i).measurable.aestronglyMeasurable
  simp only [ht.map_eq,stretch_origin,integral_div] at hh
  exact hh.symm ▸ div_nonneg (hν.origin_mean (stretchStep hu i)) hQ.le

theorem stretch_short_os (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hu : 0 < u) (hu' : (u:ℝ) ≤ 1) (W : ℝ)
    (hi : stepSize i ≤ 1) :
    IsOs (stretchLaw ν hu W (gaugeEnvelope ν ρ u) : Measure RationalField) 1
      ((stepSize i)^ρ) (fun X => |rationalOrigin i X|) := by
  let Q := gaugeEnvelope ν ρ u
  have hu₀ : 0 < (u:ℝ) := by exact_mod_cast hu
  have hQ : 0 < Q := gaugeEnvelope_pos hν hρ hu₀ hu'
  have he : stepSize (stretchStep hu i) ≤ (u:ℝ) := by
    rw [stretchStep_size]
    exact mul_le_of_le_one_right hu₀.le hi
  have hs := Real.rpow_pos_of_pos (stepSize_pos i) ρ
  have hh := short_gauge hν hρ he hu'
  rw [stretchStep_size,mul_div_cancel_left₀ _ hu₀.ne'] at hh
  have hm := (originGauge_le_iff hν _ (mul_pos hQ hs)).mp hh
  rw [← originRay_eq,show (Q*(stepSize i)^ρ)⁻¹ = ((stepSize i)^ρ)⁻¹/Q by
    rw [mul_inv,div_eq_mul_inv,mul_comm]] at hm
  have hl := (stretch_originRay ν hu W hQ i ((stepSize i)^ρ)⁻¹).trans_le hm
  have hi' := (stretch_origin_moments hν.2 hu W hQ).integrable i (inv_pos.mpr hs)
  refine ⟨(rationalOrigin_continuous i).abs.measurable.aemeasurable,?_⟩
  simp only [show ∀ z : ℝ, max |z| 0 = |z| from fun z => max_eq_left (abs_nonneg z),Real.rpow_one,div_eq_inv_mul]
  rw [← ofReal_integral_eq_lintegral_ofReal hi' (ae_of_all _ fun _ => (exp_pos _).le)]
  exact (ENNReal.ofReal_le_ofReal hl).trans_eq (by norm_num)


theorem scaled_model (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hu : 0 < u) (hu' : (u:ℝ) ≤ 1) :
    ScaledModel (stretchLaw ν hu (√((u:ℝ)*gaugeEnvelope ν ρ u)) (gaugeEnvelope ν ρ u)) ρ := by
  let Q := gaugeEnvelope ν ρ u
  let W := √((u:ℝ)*Q)
  have he : 0 < (u:ℝ) := by exact_mod_cast hu
  have hQ : 0 < Q := gaugeEnvelope_pos hν hρ he hu'
  have hW : 0 < W := Real.sqrt_pos.mpr (mul_pos he hQ)
  have hU : W^2 = (u:ℝ)*Q := Real.sq_sqrt (mul_pos he hQ).le
  have hh := hν.1.1
  refine ⟨?_,stretch_stationary hh.2.2.2.1 hu _ _,
    stretch_shear_invariant hh.2.2.2.2.1 hu hW hQ hU,
    stretch_independent hh.2.2.2.2.2.1 hu _ _,
    stretch_pressure hh.2.2.2.2.2.2.1 hu hW hQ,
    stretch_origin_moments hν.2 hu W hQ,stretch_origin_mean hh hu W hQ,
    fun _ hi => stretch_short_os hν hρ hu hu' W hi⟩
  exact (stretchLaw_ae ν hu hW hQ RegularField).mpr (hν.1.regular.mono fun _ hX =>
    stretch_regular hu hW hQ hU hX)

end FPP3
