module

public import FPP3.Area.Chord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Moving the center of the quadratic penalty
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- The infimum of F(z)+‖z‖²/d whenever attained. -/
noncomputable def siteFloor (d : ℝ) (F : SitePotential) : ℝ :=
  F 0 - siteGain d F

theorem siteFloor_measurable (d : ℝ) : Measurable (siteFloor d) :=
  (continuous_eval_const 0).measurable.sub (siteGain_measurable d)

theorem siteFloor_split (hs : 0 < t) (ht : t < 1) (X : RealField)
    (hc : CostComposes (realCost X)) :
    siteFloor (2*t*(1-t)) (splitNoise hs ht 0 0 X) = realOrigin zero_lt_one X ∧
    ∀ z, realOrigin zero_lt_one X ≤ splitNoise hs ht 0 0 X z + ‖z‖^2 / (2*t*(1-t)) := by
  have he (z) := splitNoise_restore hs ht X 0 0 z
  have hk (z : BraidSpace) : kinetic (t-0) 0 z + kinetic (1-t) z 0 = ‖z‖^2/(2*t*(1-t)) := by
    simpa [kinetic] using cut_kinetic hs ht 0 z
  simp only [hk] at he
  obtain ⟨hl,z,hz⟩ := hc 0 t 1 hs ht 0 0
  simp only [realCost_apply X zero_lt_one] at hl hz
  have hu (w) : realOrigin zero_lt_one X ≤ splitNoise hs ht 0 0 X w + ‖w‖^2/(2*t*(1-t)) :=
    (hl w).trans_eq (he w).symm
  refine ⟨?_,hu⟩
  rw [siteFloor,siteGain_value _ _ _ hu ⟨z,hz.trans (he z).symm⟩,sub_sub_cancel]

theorem DirectedLaw.siteFloor_shift (hd : DirectedLaw ν) (hs : 0 < t) (ht : t < 1)
    (v : BraidSpace) :
    IdentDistrib (siteFloor (2*t*(1-t)) ∘ movePotential v ∘ splitNoise hs ht 0 0)
      (realOrigin zero_lt_one) (ν : Measure RealField) (ν : Measure RealField) ∧
    ∀ᵐ X ∂(ν : Measure RealField), ∀ z,
      siteFloor (2*t*(1-t)) (movePotential v (splitNoise hs ht 0 0 X)) ≤
        splitNoise hs ht 0 0 X (z+v) + ‖z‖^2 / (2*t*(1-t)) := by
  let d := 2*t*(1-t)
  let F := splitNoise hs ht 0 0
  have hm := splitNoise_measurable hs ht 0 0
  have hf := siteFloor_measurable d
  have hv := hd.split_stationary hs ht 0 0 v
  have eq : (ν : Measure RealField).map (movePotential v ∘ F) =
      (ν : Measure RealField).map F := by
    rw [← Measure.map_map hv.measurable hm,hv.map_eq]
  have ha : (siteFloor d ∘ F) =ᵐ[(ν : Measure RealField)] realOrigin zero_lt_one := by
    filter_upwards [hd.regular] with X hc
    exact (siteFloor_split hs ht X hc.1).1
  constructor
  · refine ⟨(hf.comp (hv.measurable.comp hm)).aemeasurable,
      (realOrigin_continuous zero_lt_one).measurable.aemeasurable,?_⟩
    rw [← Measure.map_map hf (hv.measurable.comp hm),eq,Measure.map_map hf hm]
    exact Measure.map_congr ha
  have hl (z : BraidSpace) : ∀ᵐ X ∂(ν : Measure RealField),
      siteFloor d ((movePotential v ∘ F) X) ≤ (movePotential v ∘ F) X z + ‖z‖^2/d := by
    suffices hn : ∀ᵐ G ∂(ν : Measure RealField).map (movePotential v ∘ F),
        siteFloor d G ≤ G z + ‖z‖^2/d from ae_of_ae_map (hv.measurable.comp hm).aemeasurable hn
    rw [eq]
    refine (ae_map_iff hm.aemeasurable (measurableSet_le hf
      ((continuous_eval_const z).measurable.add_const _))).mpr ?_
    filter_upwards [hd.regular] with X hc
    exact (siteFloor_split hs ht X hc.1).1.le.trans ((siteFloor_split hs ht X hc.1).2 z)
  filter_upwards [ae_all_iff.mpr (fun i => hl (denseSeq BraidSpace i))] with X hx
  let G := (movePotential v ∘ F) X
  intro z
  change siteFloor d G ≤ G z + ‖z‖^2/d
  exact (denseRange_denseSeq BraidSpace).induction_on z (isClosed_le continuous_const
    (G.continuous.add ((continuous_id.norm.pow 2).div_const d))) hx

end FPP3
