module

public import FPP3.Braids.SharedObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exchange of the two conditionally independent samples
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P]


theorem weighted_observation (hf : Measurable F) {A : Set Ω} (ha : MeasurableSet A)
    {g : Θ → ℝ≥0∞} (hg : Measurable g) :
    (∫⁻ x in A, g (F x) ∂P) = ∫⁻ y, g y * condDistrib id F P y A ∂(P.map F) := by
  let f (z : Θ × Ω) := A.indicator (fun _ => g z.1) z.2
  have hm : Measurable f := by
    have he : f = (Prod.snd ⁻¹' A).indicator (fun z => g z.1) := by
      funext z
      by_cases hz : z.2 ∈ A <;> simp [f,hz]
    rw [he]
    exact (hg.comp measurable_fst).indicator (measurable_snd ha)
  have he : ((P.map F) ⊗ₘ condDistrib id F P) = P.map (fun x => (F x,x)) :=
    compProd_map_condDistrib hf.aemeasurable aemeasurable_id
  have hh : Measurable (fun x => (F x,x)) := hf.prodMk measurable_id
  have hn : (∫⁻ z, f z ∂((P.map F) ⊗ₘ condDistrib id F P)) = ∫⁻ x in A, g (F x) ∂P := by
    rw [he,lintegral_map hm hh,← lintegral_indicator ha]
    refine lintegral_congr fun x => ?_
    by_cases hx : x ∈ A <;> simp [f,hx]
  rw [← hn,Measure.lintegral_compProd hm]
  exact lintegral_congr fun y => lintegral_indicator_const ha (g y)

theorem sharedLaw_rectangle (hf : Measurable F) {A B : Set Ω}
    (ha : MeasurableSet A) (hb : MeasurableSet B) :
    sharedLaw P hf (A ×ˢ B) =
      ∫⁻ y, condDistrib id F P y B * condDistrib id F P y A ∂(P.map F) := by
  rw [sharedLaw,Measure.compProd_apply_prod ha hb]
  exact weighted_observation hf ha (Kernel.measurable_coe _ hb)

theorem sharedLaw_swap (P : Measure Ω) [IsProbabilityMeasure P] (hf : Measurable F) :
    MeasurePreserving Prod.swap (sharedLaw P hf) (sharedLaw P hf) := by
  refine ⟨measurable_swap,Measure.ext_prod ?_⟩
  intro A B ha hb
  rw [Measure.map_apply measurable_swap (ha.prod hb)]
  rw [show (Prod.swap ⁻¹' (A ×ˢ B)) = B ×ˢ A from Set.ext fun _ => and_comm]
  rw [sharedLaw_rectangle hf hb ha,sharedLaw_rectangle hf ha hb]
  exact lintegral_congr fun _ => mul_comm _ _

end FPP3
