module

public import FPP3.Directed.SiteGain
public import FPP3.Directed.OriginControl
public import FPP3.Indices.FixedRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The mean cost of doubling a trip from two independent sheets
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

noncomputable def middleLaw (ν : ProbabilityMeasure RealField) (ht : 0 < t) :
    Measure SitePotential :=
  (ν : Measure RealField).map (splitNoise ht (lt_add_of_pos_right _ ht) 0 0)

/-- Expected benefit from choosing the midpoint, in units of the mean
cost of one leg above the time constant. -/
noncomputable def relativeGain (ν : ProbabilityMeasure RealField) (ht : 0 < t) : ℝ :=
  (∫ F, siteGain t F ∂middleLaw ν ht) / fieldBias ν ht

theorem DirectedLaw.middle_product (h : DirectedLaw ν) (ht : 0 < t) :
    middleLaw ν ht =
      (((ν : Measure RealField).map (noiseSheet ht)).prod
        ((ν : Measure RealField).map (noiseSheet (lt_add_of_pos_right t ht)))).map
          (middleNoise 0 0) := by
  have hh := lt_add_of_pos_right t ht
  have hl := noiseSheet_measurable ht
  have hr := noiseSheet_measurable hh
  rw [← (h.independent_sheets ht hh).map_prod_eq_prod_map_map hl.aemeasurable hr.aemeasurable,
    Measure.map_map (middleNoise_measurable _ _) (hl.prodMk hr)]
  rfl

theorem DirectedLaw.gain_mean (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (ht : 0 < t) : Integrable (siteGain t) (middleLaw ν ht) ∧
    (∫ F, siteGain t F ∂middleLaw ν ht) = 2*fieldBias ν ht - fieldBias ν (add_pos ht ht) := by
  have hu := lt_add_of_pos_right t ht
  have hl := hp.origin_integrable ht
  have hb : Integrable (pointNoise hu 0 0) (ν : Measure RealField) :=
    (h.one_point hu 0 0).integrable_iff.mpr (hp.origin_integrable _)
  have hc := hp.origin_integrable (add_pos ht ht)
  have he : siteGain t ∘ splitNoise ht hu 0 0 =ᵐ[(ν : Measure RealField)]
      fun X => realOrigin ht X + pointNoise hu 0 0 X - realOrigin (add_pos ht ht) X :=
    h.regular.mono fun X hx => siteGain_split ht hu X hx.1
  have hm := (siteGain_measurable t).aestronglyMeasurable (μ := middleLaw ν ht)
  have hs := (splitNoise_measurable ht hu 0 0).aemeasurable (μ := (ν : Measure RealField))
  refine ⟨(integrable_map_measure hm hs).mpr (((hl.add hb).sub hc).congr he.symm),?_⟩
  rw [middleLaw,integral_map hs hm]
  refine (integral_congr_ae he).trans ?_
  have hi' : Integrable (fun X => realOrigin ht X + pointNoise hu 0 0 X)
      (ν : Measure RealField) := hl.add hb
  rw [integral_sub hi' hc,integral_add hl hb,(h.one_point hu 0 0).integral_eq]
  have hi : fieldBias ν (sub_pos.mpr hu) = fieldBias ν ht := by
    congr 1
    exact add_sub_cancel_right t t
  change fieldBias ν ht + fieldBias ν (sub_pos.mpr hu) - _ = _
  rw [hi,two_mul]
  rfl

theorem DirectedLaw.relative_gain (h : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (hc₁ : 0 < c₁) (ht : 0 < t) :
    0 ≤ relativeGain ν ht ∧
    2 - relativeGain ν ht = limitBias ν (t+t) / limitBias ν t := by
  have hb := hp.bias_pos hc₁ ht
  rw [limitBias,dite_eq_left ht] at hb
  constructor
  · exact div_nonneg (integral_nonneg (fun _ => ENNReal.toReal_nonneg)) hb.le
  rw [relativeGain,(h.gain_mean hp ht).2,limitBias,limitBias,
    dite_eq_left ht,dite_eq_left (add_pos ht ht)]
  field_simp
  ring

end FPP3
