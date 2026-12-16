module

public import FPP3.Directed.SiteGain
public import FPP3.Braids.PriceSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A measurable min-plus composition of two cost sheets
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- Keep the kinetic energy in each sheet. Subtracting the quadratic
term here cancels the term built into siteGain. -/
noncomputable def middlePrice (x y : BraidSpace) (Z : BraidSlice × BraidSlice) :
    SitePotential :=
  middleNoise x y Z - ⟨fun z => ‖z‖^2,continuous_id.norm.pow 2⟩

theorem middlePrice_measurable (x y : BraidSpace) : Measurable (middlePrice x y) :=
  (middleNoise_measurable _ _).sub measurable_const

noncomputable def joinedPrice (x y : BraidSpace) (Z : BraidSlice × BraidSlice) : ℝ :=
  Z.1 (x,0) + Z.2 (0,y) - siteGain 1 (middlePrice x y Z)

theorem joinedPrice_measurable (x y : BraidSpace) : Measurable (joinedPrice x y) :=
  (((continuous_eval_const (x,0)).measurable.comp measurable_fst).add
    ((continuous_eval_const (0,y)).measurable.comp measurable_snd)).sub
      ((siteGain_measurable 1).comp (middlePrice_measurable _ _))

theorem joinedPrice_eq (Z : BraidSlice × BraidSlice) (m : ℝ)
    (hl : ∀ z, m ≤ Z.1 (x,z) + Z.2 (z,y)) (he : ∃ z, m = Z.1 (x,z) + Z.2 (z,y)) :
    joinedPrice x y Z = m := by
  have hh (z) : middlePrice x y Z z + ‖z‖^2/1 = Z.1 (x,z) + Z.2 (z,y) := by
    change Z.1 (x,z) + Z.2 (z,y) - ‖z‖^2 + ‖z‖^2/1 = _
    rw [div_one,sub_add_cancel]
  have hv := siteGain_value 1 (middlePrice x y Z) m
    (by simpa only [hh] using hl) (by simpa only [hh] using he)
  have hz := hh 0
  simp only [norm_zero,zero_pow (by decide : 2 ≠ 0),zero_div,add_zero] at hz
  rw [joinedPrice,hv,hz,sub_sub_cancel]

/-- Compose two sheets and subtract their composed value at the origin.
The dense evaluations give a measurable definition on the whole space.
On admissible pairs they reconstruct the continuous minimum exactly. -/
noncomputable def joinSheets (Z : BraidSlice × BraidSlice) : BraidSlice :=
  densePrices_embedding.invFun (fun n =>
    let p := denseSeq BraidPair n
    joinedPrice p.1 p.2 Z - joinedPrice 0 0 Z)

theorem joinSheets_measurable : Measurable joinSheets :=
  densePrices_embedding.measurable_invFun.comp
    (Measurable.of_eval fun n => (joinedPrice_measurable (denseSeq BraidPair n).1
      (denseSeq BraidPair n).2).sub (joinedPrice_measurable 0 0))

theorem joinSheets_eq (Z : BraidSlice × BraidSlice)
    (hs : ∀ x y, joinedPrice x y Z - joinedPrice 0 0 Z = S (x,y)) :
    joinSheets Z = S := by
  refine Eq.trans ?_ (densePrices_embedding.leftInverse_invFun S)
  apply congrArg densePrices_embedding.invFun
  funext n
  exact hs _ _

end FPP3
