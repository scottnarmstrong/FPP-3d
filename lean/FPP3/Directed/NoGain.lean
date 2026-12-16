module

public import FPP3.Directed.PointMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# What equality in the mean triangle inequality would imply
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

theorem DirectedLaw.bias_sum (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hs : 0 < s) (ht : 0 < t)
    (he : ∀ᵐ X ∂(ν : Measure RealField), realOrigin (add_pos hs ht) X =
      realOrigin hs X + pointNoise (lt_add_of_pos_right s ht) 0 0 X) :
    fieldBias ν (add_pos hs ht) = fieldBias ν hs + fieldBias ν ht := by
  obtain ⟨hb,hh⟩ := h.next_mean hp s ht
  exact (integral_congr_ae he).trans ((integral_add (hp.origin_integrable hs) hb).trans
    (congrArg (fun r => fieldBias ν hs + r) hh))

theorem DirectedLaw.no_gain (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hs : 0 < s) (ht : 0 < t)
    (hm : fieldBias ν hs + fieldBias ν ht ≤ fieldBias ν (add_pos hs ht)) :
    ∀ᵐ X ∂(ν : Measure RealField), realOrigin (add_pos hs ht) X =
      realOrigin hs X + pointNoise (lt_add_of_pos_right s ht) 0 0 X := by
  have hu := lt_add_of_pos_right s ht
  let V (X : RealField) := realOrigin hs X + pointNoise hu 0 0 X
  have ha := hp.origin_integrable hs
  obtain ⟨hb,he⟩ := h.next_mean hp s ht
  have hc := hp.origin_integrable (add_pos hs ht)
  have hi : Integrable V (ν : Measure RealField) := ha.add hb
  have hn : ∀ᵐ X ∂(ν : Measure RealField), 0 ≤ V X - realOrigin (add_pos hs ht) X := by
    filter_upwards [h.regular] with X hX
    have hh := (hX.1 0 s (s+t) hs hu 0 0).1 0
    simp only [realCost_apply X (add_pos hs ht),realCost_apply X hs,realCost_apply X hu] at hh
    unfold V
    rw [pointNoise,noiseSheet_apply,realCost_apply X hu]
    simp only [kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero,sub_nonneg]
    exact hh
  have h₀ : (∫ X, V X - realOrigin (add_pos hs ht) X ∂(ν : Measure RealField)) = 0 := by
    refine le_antisymm ?_ (integral_nonneg_of_ae hn)
    rw [integral_sub hi hc,sub_nonpos]
    unfold V
    rw [integral_add ha hb,he]
    exact hm
  have hz := (integral_eq_zero_iff_of_nonneg_ae hn (hi.sub hc)).mp h₀
  exact hz.mono fun X hx => (sub_eq_zero.mp hx).symm

theorem DirectedLaw.split_differences (h : DirectedLaw ν) (hs : 0 < s) (ht : s < u)
    (z : BraidSpace) : IndepFun
      (pointNoise hs 0 0 - pointNoise hs 0 z)
      (pointNoise ht 0 0 - pointNoise ht z 0) (ν : Measure RealField) := by
  have hm (x y : BraidSpace) :
      Measurable (fun Z : BraidSlice => Z (0,0) - Z (x,y)) :=
    (continuous_eval_const _).measurable.sub (continuous_eval_const _).measurable
  exact (h.independent_sheets hs ht).comp (hm 0 z) (hm z 0)

end FPP3
