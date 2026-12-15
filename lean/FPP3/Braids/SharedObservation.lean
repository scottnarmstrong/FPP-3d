module

public import FPP3.Braids.ProjectedCoupling
public import FPP3.Braids.TangentWeights
public import Mathlib.Probability.Kernel.Composition.IntegralCompProd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A pair of conditionally independent samples with a common observation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P]


noncomputable def sharedLaw (P : Measure Ω) [IsProbabilityMeasure P] {F : Ω → Θ}
    (hf : Measurable F) : Measure (Ω × Ω) :=
  P ⊗ₘ (condDistrib id F P).comap F hf

instance sharedLaw_probability (hf : Measurable F) : IsProbabilityMeasure (sharedLaw P hf) := by
  unfold sharedLaw
  infer_instance

theorem sharedLaw_projection (hf : Measurable F) :
    (sharedLaw P hf).map (fun z => (F z.1,z.2)) = P.map (fun x => (F x,x)) := by
  rw [sharedLaw,projected_compProd hf]
  exact compProd_map_condDistrib hf.aemeasurable aemeasurable_id

theorem sharedLaw_first (P : Measure Ω) [IsProbabilityMeasure P] (hf : Measurable F) :
    MeasurePreserving Prod.fst (sharedLaw P hf) P :=
  ⟨measurable_fst,Measure.fst_compProd _ _⟩

theorem sharedLaw_second (P : Measure Ω) [IsProbabilityMeasure P] (hf : Measurable F) :
    MeasurePreserving Prod.snd (sharedLaw P hf) P := by
  refine ⟨measurable_snd,?_⟩
  have he : Prod.snd ∘ (fun z : Ω × Ω => (F z.1,z.2)) = Prod.snd := rfl
  have hm : Measurable (fun z : Ω × Ω => (F z.1,z.2)) :=
    (hf.comp measurable_fst).prodMk measurable_snd
  have hn : Measurable (fun x => (F x,x)) := hf.prodMk measurable_id
  rw [← he,← Measure.map_map measurable_snd hm,sharedLaw_projection hf,
    Measure.map_map measurable_snd hn]
  exact Measure.map_id

theorem sharedLaw_agreement [MeasurableEq Θ] (P : Measure Ω) [IsProbabilityMeasure P]
    (hf : Measurable F) : ∀ᵐ z ∂sharedLaw P hf, F z.1 = F z.2 := by
  have ha : ∀ᵐ t ∂(sharedLaw P hf).map (fun z => (F z.1,z.2)), t.1 = F t.2 := by
    rw [sharedLaw_projection hf]
    exact (ae_map_iff (hf.prodMk measurable_id).aemeasurable
      (measurableSet_eq_fun measurable_fst (hf.comp measurable_snd))).mpr
      (ae_of_all _ fun _ => rfl)
  exact ae_of_ae_map ((hf.comp measurable_fst).prodMk measurable_snd).aemeasurable ha

end FPP3
