module

public import FPP3.Directed.ShiftSheet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Every centered point cost has the law at the origin for the same duration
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

noncomputable def pointNoise (h : s < t) (x y : BraidSpace) (X : RealField) : ℝ :=
  noiseSheet h X (x,y)

theorem pointNoise_measurable (h : s < t) (x y : BraidSpace) : Measurable (pointNoise h x y) :=
  (continuous_eval_const (x,y)).measurable.comp (noiseSheet_measurable h)

theorem pointNoise_shift (hst : s < t) (x y : BraidSpace) :
    pointNoise hst x y =
      realOrigin (sub_pos.mpr hst) ∘
        (shearReal ((t-s)⁻¹ • (y-x)) ∘ translateReal s x) := by
  let w := (t-s)⁻¹ • (y-x)
  have he : (t-s) • w = y-x := smul_inv_smul₀ (sub_pos.mpr hst).ne' _
  have hd : dist (0 : BraidSpace) (y-x) = dist x y := by
    rw [dist_zero_left,← dist_eq_norm,dist_comm]
  ext X
  change X ⟨((s,x),(t,y)),hst⟩ - kinetic (t-s) x y =
    X ⟨((0+s,0+(0:ℝ) • w+x),(t-s+s,0+(t-s) • w+x)),_⟩ -
      kinetic (t-s-0) (0+(0:ℝ) • w) (0+(t-s) • w) + kinetic (t-s-0) 0 0
  simp only [kinetic,he,zero_add,zero_smul,sub_zero,sub_add_cancel,hd,
    dist_self,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,zero_div,add_zero]

theorem DirectedLaw.one_point (h : DirectedLaw ν) (hst : s < t) (x y : BraidSpace) :
    IdentDistrib (pointNoise hst x y) (realOrigin (sub_pos.mpr hst))
      (ν : Measure RealField) (ν : Measure RealField) := by
  have hm := (realOrigin_continuous (sub_pos.mpr hst)).measurable
  refine ⟨(pointNoise_measurable _ _ _).aemeasurable,hm.aemeasurable,?_⟩
  have hh := (h.shear ((t-s)⁻¹ • (y-x))).comp (h.stationary s x)
  rw [pointNoise_shift,← Measure.map_map hm hh.measurable,hh.map_eq]

theorem pointNoise_zero (hs : 0 < s) : pointNoise hs 0 0 = realOrigin hs := by
  ext X
  rw [pointNoise,noiseSheet_apply,realCost_apply X hs]
  simp [kinetic,realOrigin]

end FPP3
