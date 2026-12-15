module

public import FPP3.Braids.SharedCentering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A vanishing mixed moment with an exterior-conditioned copy
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P]


theorem TangentBound.shared_cross (h : TangentBound P L U D₀ K) (hl : CoupledShifts P L)
    (hf : Measurable F) (ho : Measurable[shiftInfo L] F)
    (hv : Measurable V) (hi : MemLp V 2 P) (hd : MemLp D₀ 2 P) :
    (∫ z, V z.1 * D₀ z.2 ∂sharedLaw P hf) = 0 := by
  have hw : Measurable[(valueInfo L U).prod mΩ] (fun z : Ω × Ω => V z.2) :=
    hv.comp (@measurable_snd _ _ (valueInfo L U) mΩ)
  have he : Integrable (fun z => V z.2 * D₀ z.1) (sharedLaw P hf) :=
    (hi.comp_measurePreserving (sharedLaw_second P hf)).integrable_mul
      (hd.comp_measurePreserving (sharedLaw_first P hf))
  have hs := sharedLaw_swap P hf
  have hm : Measurable (fun z : Ω × Ω => V z.1 * D₀ z.2) :=
    (hv.comp measurable_fst).mul (h.2.2.1.comp measurable_snd)
  calc
    _ = ∫ z, V z.1 * D₀ z.2 ∂(sharedLaw P hf).map Prod.swap := by rw [hs.map_eq]
    _ = ∫ z, V z.2 * D₀ z.1 ∂sharedLaw P hf := integral_map hs.measurable.aemeasurable
      hm.aestronglyMeasurable
    _ = 0 := h.shared_mean hl hf (ho.mono le_sup_left le_rfl) hw he

end FPP3
