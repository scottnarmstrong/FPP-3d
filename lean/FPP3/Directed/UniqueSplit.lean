module

public import FPP3.Directed.UniqueSite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Almost sure uniqueness of the optimizing position at a fixed split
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

theorem splitNoise_restore (hs : s < t) (ht : t < u) (X : RealField) (x y z : BraidSpace) :
    splitNoise hs ht x y X z + (kinetic (t-s) x z + kinetic (u-t) z y) =
      realCost X s t x z + realCost X t u z y := by
  change noiseSheet hs X (x,z) + noiseSheet ht X (z,y) + _ = _
  rw [noiseSheet_apply,noiseSheet_apply]
  ring

theorem DirectedLaw.unique_split (h : DirectedLaw ν) (hs : s < t) (ht : t < u)
    (x y : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField), ∃! z : BraidSpace,
      realCost X s u x y = realCost X s t x z + realCost X t u z y := by
  have ha := sub_pos.mpr hs
  have hb := sub_pos.mpr ht
  let D (z : BraidSpace) := kinetic (t-s) x z + kinetic (u-t) z y
  have hc : Continuous D := by
    unfold D kinetic
    fun_prop
  have hp := h.split_stationary hs ht x y
  have hm := splitNoise_measurable hs ht x y
  have hh := hp.unique hc (split_penalty _ _ x y) (by positivity)
  have he := ae_of_ae_map hm.aemeasurable hh
  filter_upwards [h.regular,he] with X hreg hu
  obtain ⟨hl,z,hz⟩ := hreg.1 s t u hs ht x y
  have hs' (w) (hw : realCost X s u x y = realCost X s t x w + realCost X t u w y) :
      SiteMinimum (splitNoise hs ht x y X) D w := by
    intro w'
    unfold D
    rw [splitNoise_restore,splitNoise_restore,← hw]
    exact hl _
  exact ⟨z,hz,fun w hw => hu w z (hs' w hw) (hs' z hz)⟩

end FPP3
