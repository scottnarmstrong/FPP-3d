module

public import FPP3.Directed.RealEnvelope
public import FPP3.Braids.StretchRegularity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A continuous real-time field is determined by its rational restrictions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem realField_polish : PolishSpace RealField := by
  let : IsCompletelyMetrizableSpace RealField :=
    IsCompletelyMetrizableSpace.of_completeSpace_metrizable
  exact PolishSpace.mk

attribute [local instance] realField_polish

theorem restrictTimes_injective : Function.Injective restrictTimes := by
  intro X Y he
  ext ⟨⟨⟨s,x⟩,⟨t,y⟩⟩,hst⟩
  change s < t at hst
  obtain ⟨l,hl⟩ := rational_times s
  obtain ⟨m,hm⟩ := rational_times t
  have hh (Z : RealField) := realCost_tendsto Z hst hl hm
    (tendsto_const_nhds (x := x)) (tendsto_const_nhds (x := y))
  have hg : realCost X s t x y = realCost Y s t x y := by
    refine tendsto_nhds_unique (hh X) ((hh Y).congr' ?_)
    filter_upwards [hl.eventually_lt hm hst] with j hj
    have hj' : l j < m j := by exact_mod_cast hj
    rw [realCost_rational _ hj',realCost_rational _ hj',he]
  rwa [realCost_apply X hst,realCost_apply Y hst] at hg

theorem restrictTimes_embedding : MeasurableEmbedding restrictTimes :=
  restrictTimes_continuous.measurableEmbedding restrictTimes_injective

theorem preserves_of_restriction {P : Measure RealField}
    {f : RealField → RealField} {g : RationalField → RationalField}
    (hf : Measurable f) (hg : MeasurePreserving g (P.map restrictTimes) (P.map restrictTimes))
    (he : ∀ X, restrictTimes (f X) = g (restrictTimes X)) :
    MeasurePreserving f P P := by
  refine ⟨hf,restrictTimes_embedding.map_injective ?_⟩
  rw [Measure.map_map restrictTimes_continuous.measurable hf,
    show restrictTimes ∘ f = g ∘ restrictTimes from funext he,
    ← Measure.map_map hg.measurable restrictTimes_continuous.measurable,hg.map_eq]

end FPP3
