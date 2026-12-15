module

public import FPP3.Braids.SharedSymmetry
public import Mathlib.MeasureTheory.Function.AEEqOfLIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing independent observations under conditional resampling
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


theorem sharedLaw_independent_event (hf : Measurable F) {A B : Set Ω}
    (ha : MeasurableSet A) (hb : MeasurableSet B)
    (hi : ∀ s, MeasurableSet s → P (F ⁻¹' s ∩ B) = P (F ⁻¹' s) * P B) :
    sharedLaw P hf (A ×ˢ B) = P A * P B := by
  have he : (fun y => condDistrib id F P y B) =ᵐ[P.map F] (fun _ => P B) := by
    refine ae_eq_of_forall_setLIntegral_eq_of_sigmaFinite (Kernel.measurable_coe _ hb)
      measurable_const fun s hs _ => ?_
    rw [setLIntegral_const,Measure.map_apply hf hs,mul_comm,
      Measure.restrict_map hf hs,lintegral_map (Kernel.measurable_coe _ hb) hf,
      setLIntegral_preimage_condDistrib hf aemeasurable_id hb hs]
    exact hi s hs
  have hh : ∀ᵐ x ∂P, condDistrib id F P (F x) B = P B := ae_of_ae_map hf.aemeasurable he
  rw [sharedLaw,Measure.compProd_apply_prod ha hb,mul_comm,← setLIntegral_const]
  exact lintegral_congr_ae (ae_restrict_of_ae hh)

theorem sharedLaw_independent (hf : Measurable F) (hg : Measurable G)
    (hi : IndepFun F G P) {A : Set Ω} {B : Set Ξ} (ha : MeasurableSet A)
    (hb : MeasurableSet B) :
    sharedLaw P hf (A ×ˢ (G ⁻¹' B)) = P A * P (G ⁻¹' B) :=
  sharedLaw_independent_event hf ha (hg hb) fun _ hs =>
    hi.measure_inter_preimage_eq_mul _ _ hs hb

theorem sharedLaw_observations (hf : Measurable F) (hg : Measurable G) (hh : Measurable H)
    (hi : IndepFun F (fun x => (G x,H x)) P) (hj : IndepFun G H P) :
    P.map (fun x => (F x,G x,H x)) =
      (sharedLaw P hf).map (fun z => (F z.1,G z.1,H z.2)) := by
  have he : Measurable (fun x => (F x,G x,H x)) := hf.prodMk (hg.prodMk hh)
  have he' : Measurable (fun z : Ω × Ω => (F z.1,G z.1,H z.2)) :=
    (hf.comp measurable_fst).prodMk ((hg.comp measurable_fst).prodMk (hh.comp measurable_snd))
  have ih : IndepFun F H P := hi.comp measurable_id measurable_snd
  have ig : IndepFun F G P := hi.comp measurable_id measurable_fst
  refine Measure.ext_prod₃ ?_
  intro A B C ha hb hc
  rw [Measure.map_apply he (ha.prod (hb.prod hc)),Measure.map_apply he' (ha.prod (hb.prod hc))]
  rw [show (fun z : Ω × Ω => (F z.1,G z.1,H z.2)) ⁻¹' (A ×ˢ B ×ˢ C) =
      (F ⁻¹' A ∩ G ⁻¹' B) ×ˢ (H ⁻¹' C) from Set.ext fun _ => and_assoc.symm]
  change P (F ⁻¹' A ∩ (fun x => (G x,H x)) ⁻¹' (B ×ˢ C)) =
    sharedLaw P hf ((F ⁻¹' A ∩ G ⁻¹' B) ×ˢ (H ⁻¹' C))
  rw [sharedLaw_independent hf hh ih ((hf ha).inter (hg hb)) hc,
    hi.measure_inter_preimage_eq_mul _ _ ha (hb.prod hc),
    ig.measure_inter_preimage_eq_mul _ _ ha hb]
  change P (F ⁻¹' A) * P (G ⁻¹' B ∩ H ⁻¹' C) = _
  rw [hj.measure_inter_preimage_eq_mul _ _ hb hc,mul_assoc]

end FPP3
