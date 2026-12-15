module

public import FPP3.Braids.LeadSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Centering the contribution of the feasible lower value
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable {A B : Set Ω} {C₀ : Ω → ℝ}
variable [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P]


theorem leadSlope_integrable (hf : Measurable F) (ha : MeasurableSet A) (hb : MeasurableSet B)
    (hu : Measurable U) (hv : Measurable V) (hc : Measurable C₀)
    (hd : Measurable D₀) (hi : Integrable D₀ P) :
    Integrable (leadSlope A B U V C₀ D₀) (sharedLaw P hf) := by
  refine ((sharedLaw_first P hf).integrable_comp_of_integrable hi).mono
    (leadSlope_measurable ha hb hu hv hc hd).aestronglyMeasurable ?_
  exact ae_of_all _ fun z => by
    rw [Real.norm_eq_abs,Real.norm_eq_abs]
    exact leadSlope_abs _ _ _ _ _ _ _

theorem TangentBound.lead_mean (h : TangentBound P L U D₀ K) (hl : CoupledShifts P L)
    (hf : Measurable F) (ho : Measurable[shiftInfo L] F)
    (ha : MeasurableSet[shiftInfo L] A) (hb : MeasurableSet B)
    (hv : Measurable V) (hc : Measurable[shiftInfo L] C₀) :
    (∫ z, leadSlope A B U V C₀ D₀ z ∂sharedLaw P hf) = 0 := by
  have ht : shiftInfo L ≤ valueInfo L U := le_sup_left
  have hm := leadWeight_pair (ht A ha) hb (valueInfo_value L U) hv (hc.mono ht le_rfl)
  have hi := leadSlope_integrable hf (shiftInfo_le L A ha) hb h.2.1 hv
    (hc.mono (shiftInfo_le L) le_rfl) h.2.2.1 h.2.2.2.2.1
  exact h.shared_mean hl hf (ho.mono ht le_rfl) hm hi

end FPP3
