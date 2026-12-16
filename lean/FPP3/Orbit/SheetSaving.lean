module

public import FPP3.Orbit.PairLaw
public import FPP3.Directed.MiddleLaw
public import FPP3.Orbit.SavingScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Recovering the mean saving from independent sheets
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- For sheets centered to vanish at the origin the value at a prescribed
join at zero is zero. Its improvement is the negative of the minimum. -/
noncomputable def sheetSaving (Q : Measure BraidSlice) : ℝ :=
  ∫ Z, -joinedPrice 0 0 Z ∂Q.prod Q

noncomputable def fourSheetRatio (Q : Measure BraidSlice) : ℝ :=
  sheetSaving (joinedLaw Q)

theorem DirectedLaw.saving_sheet (hν : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t) (hw : 0 < w) (hb : 0 < b) :
    sheetSaving (offsetLaw ν ht w b) = midpointSaving (limitBias ν) t / b := by
  let R := splitNoise ht (lt_add_of_pos_right t ht) 0 0
  have he : (fun X => -joinedPrice 0 0 (sheetPair ht w b X)) =ᵐ[(ν : Measure RealField)]
      fun X => siteGain t (R X) / b := by
    refine hν.regular.mono fun X hx => ?_
    have hi := siteGain_split ht (lt_add_of_pos_right t ht) X hx.1
    change -joinedPrice 0 0 (sheetPair ht w b X) = siteGain t (R X) / b
    rw [joinedPrice_pair ht hw hb hx.1,smul_zero]
    unfold R
    rw [hi,← pointNoise_zero ht,← pointNoise_zero (ht.trans (lt_add_of_pos_right t ht))]
    simp only [pointNoise,noiseSheet_apply,kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),
      zero_div,sub_zero]
    ring
  have hm := (siteGain_measurable t).aestronglyMeasurable (μ := middleLaw ν ht)
  have hs : Measurable R := splitNoise_measurable _ _ _ _
  have hx := (hν.gain_mean hp ht).2
  rw [middleLaw,integral_map hs.aemeasurable hm] at hx
  have hj : Measurable (fun Z => -joinedPrice 0 0 Z) := (joinedPrice_measurable _ _).neg
  rw [sheetSaving,← hν.pair_law,integral_map (sheetPair_measurable ht w b).aemeasurable
    hj.aestronglyMeasurable,integral_congr_ae he,integral_div]
  unfold R
  rw [hx,midpointSaving,limitBias,limitBias,dite_eq_left ht,dite_eq_left (add_pos ht ht),two_mul]

theorem DirectedLaw.four_sheet (hν : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t) (hw : 0 < w) (hb : 0 < b) :
    fourSheetRatio (offsetLaw ν ht w b) = midpointSaving (limitBias ν) (t+t) / b := by
  rw [fourSheetRatio,hν.join_law ht hw hb,hν.saving_sheet hp _ hw hb]

end FPP3
