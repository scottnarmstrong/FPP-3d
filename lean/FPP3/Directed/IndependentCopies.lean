module

public import FPP3.Directed.Reversible
public import FPP3.Directed.MiddleLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The law of the midpoint gain from two independent copies
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

noncomputable def legNoise (Z : BraidSlice) : SitePotential :=
  Z.comp ⟨fun z => (0,z),continuous_const.prodMk continuous_id⟩

noncomputable def returnNoise (Z : BraidSlice) : SitePotential :=
  Z.comp ⟨fun z => (z,0),continuous_id.prodMk continuous_const⟩

theorem legNoise_measurable : Measurable legNoise :=
  ContinuousMap.measurable_iff_eval.mpr (fun z => (continuous_eval_const (0,z)).measurable)

theorem returnNoise_measurable : Measurable returnNoise :=
  ContinuousMap.measurable_iff_eval.mpr (fun z => (continuous_eval_const (z,0)).measurable)

noncomputable def legLaw (ν : ProbabilityMeasure RealField) (ht : 0 < t) :
    Measure SitePotential :=
  (ν : Measure RealField).map (legNoise ∘ noiseSheet ht)

theorem DirectedLaw.return_law (h : DirectedLaw ν) (hr : Reversible ν) (ht : 0 < t) :
    (ν : Measure RealField).map (returnNoise ∘ noiseSheet (lt_add_of_pos_right t ht)) =
      legLaw ν ht := by
  let R := reverseField (LinearIsometryEquiv.refl ℝ _) ∘ translateReal (t+t) 0
  have hm : MeasurePreserving R (ν : Measure RealField) (ν : Measure RealField) :=
    (hr _).comp (h.stationary _ _)
  have he : returnNoise ∘ noiseSheet (lt_add_of_pos_right t ht) =
      (legNoise ∘ noiseSheet ht) ∘ R := by
    ext X z
    exact (reverse_interval ht X 0 z).symm
  rw [he,← Measure.map_map (legNoise_measurable.comp (noiseSheet_measurable ht))
    hm.measurable,hm.map_eq]
  rfl

theorem DirectedLaw.independent_copies (h : DirectedLaw ν)
    (hr : Reversible ν) (ht : 0 < t) :
    middleLaw ν ht = ((legLaw ν ht).prod (legLaw ν ht)).map
      (fun z : SitePotential × SitePotential => z.1 + z.2) := by
  have hu := lt_add_of_pos_right t ht
  have hi := (h.independent_sheets ht hu).comp legNoise_measurable returnNoise_measurable
  have hl := legNoise_measurable.comp (noiseSheet_measurable ht)
  have hb := returnNoise_measurable.comp (noiseSheet_measurable hu)
  have he := hi.map_prod_eq_prod_map_map hl.aemeasurable hb.aemeasurable
  rw [h.return_law hr ht] at he
  have hm : Measurable (fun z : SitePotential × SitePotential => z.1 + z.2) :=
    (continuous_fst.add continuous_snd).measurable
  rw [show (legLaw ν ht).prod (legLaw ν ht) = _ from he.symm,Measure.map_map hm (hl.prodMk hb)]
  rfl

end FPP3
