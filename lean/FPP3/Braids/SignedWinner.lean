module

public import FPP3.Braids.LeadCentering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The zero mean of the signed winner in the conditional product law
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable {A B : Set Ω} {C₀ : Ω → ℝ}
variable [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P]


noncomputable def signedWinner (A B : Set Ω) (U V C₀ J D₀ : Ω → ℝ) (z : Ω × Ω) : ℝ :=
  leadSlope B A V U C₀ D₀ z.swap - leadSlope A B U V C₀ J z

omit [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P] mΩ in
theorem signedWinner_abs (A B : Set Ω) (U V C₀ J D₀ : Ω → ℝ) (z : Ω × Ω) :
    |signedWinner A B U V C₀ J D₀ z| ≤ |D₀ z.2| + |J z.1| :=
  (abs_sub _ _).trans (add_le_add (leadSlope_abs _ _ _ _ _ _ _) (leadSlope_abs _ _ _ _ _ _ _))

omit [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P] in
theorem signedWinner_measurable (ha : MeasurableSet A) (hb : MeasurableSet B)
    (hu : Measurable U) (hv : Measurable V) (hc : Measurable C₀)
    (hj : Measurable J) (hd : Measurable D₀) :
    Measurable (signedWinner A B U V C₀ J D₀) :=
  ((leadSlope_measurable hb ha hv hu hc hd).comp measurable_swap).sub
    (leadSlope_measurable ha hb hu hv hc hj)

theorem signedWinner_zero {K' : ℝ} (hu : TangentBound P L U J K) (hv : TangentBound P L V D₀ K')
    (hl : CoupledShifts P L) (hf : Measurable F) (ho : Measurable[shiftInfo L] F)
    (ha : MeasurableSet[shiftInfo L] A) (hb : MeasurableSet[shiftInfo L] B)
    (hc : Measurable[shiftInfo L] C₀) :
    (∫ z, signedWinner A B U V C₀ J D₀ z ∂sharedLaw P hf) = 0 := by
  have ha' := shiftInfo_le L A ha
  have hb' := shiftInfo_le L B hb
  have hc' := hc.mono (shiftInfo_le L) le_rfl
  have h₁ := leadSlope_integrable hf ha' hb' hu.2.1 hv.2.1 hc' hu.2.2.1 hu.2.2.2.2.1
  have h₂ := leadSlope_integrable hf hb' ha' hv.2.1 hu.2.1 hc' hv.2.2.1 hv.2.2.2.2.1
  have hs := sharedLaw_swap P hf
  have he : (∫ z, leadSlope B A V U C₀ D₀ z.swap ∂sharedLaw P hf) = 0 := by
    rw [← integral_map hs.measurable.aemeasurable
      (leadSlope_measurable hb' ha' hv.2.1 hu.2.1 hc' hv.2.2.1).aestronglyMeasurable,
      hs.map_eq]
    exact hv.lead_mean hl hf ho hb ha' hu.2.1 hc
  have hi : Integrable (fun z => leadSlope B A V U C₀ D₀ z.swap) (sharedLaw P hf) :=
    hs.integrable_comp_of_integrable h₂
  unfold signedWinner
  rw [integral_sub hi h₁,he,
    hu.lead_mean hl hf ho ha hb' hv.2.1 hc,sub_zero]

end FPP3
