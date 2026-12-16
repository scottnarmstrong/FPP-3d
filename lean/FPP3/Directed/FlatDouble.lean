module

public import FPP3.Directed.FlatSheet
public import FPP3.Braids.KineticTriangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Flat noise sheets would double both their duration and their mean cost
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

theorem translate_noise (s : ℝ) (ht : 0 < t) (X : RealField) (x y : BraidSpace) :
    pointNoise ht x y (translateReal s 0 X) = pointNoise (lt_add_of_pos_right s ht) x y X := by
  change X ⟨((0+s,x+0),(t+s,y+0)),_⟩ - kinetic (t-0) x y =
    X ⟨((s,x),(s+t,y)),_⟩ - kinetic (s+t-s) x y
  simp only [zero_add,add_zero,sub_zero,add_sub_cancel_left,add_comm t s]

theorem flat_composition (ht : 0 < t) (hc : CostComposes (realCost X))
    (hl : ∀ x y, pointNoise ht x y X = realOrigin ht X)
    (hr : ∀ x y, pointNoise (lt_add_of_pos_right t ht) x y X =
      pointNoise (lt_add_of_pos_right t ht) 0 0 X) (x y : BraidSpace) :
    pointNoise (add_pos ht ht) x y X =
      realOrigin ht X + pointNoise (lt_add_of_pos_right t ht) 0 0 X := by
  let z := midpoint ℝ x y
  have hk : kinetic t x z + kinetic t z y = kinetic (t+t) x y := by
    unfold z kinetic
    rw [dist_left_midpoint,dist_midpoint_right,Real.norm_of_nonneg zero_le_two]
    field_simp
    ring
  obtain ⟨hh,w,hw⟩ := hc 0 t (t+t) ht (lt_add_of_pos_right _ ht) x y
  have he (v) : realCost X 0 t x v + realCost X t (t+t) v y =
      realOrigin ht X + pointNoise (lt_add_of_pos_right t ht) 0 0 X +
        (kinetic t x v + kinetic t v y) := by
    rw [← hl x v,← hr v y,pointNoise,pointNoise,noiseSheet_apply,noiseSheet_apply,
      sub_zero,add_sub_cancel_right]
    ring
  rw [pointNoise,noiseSheet_apply,sub_zero]
  have h₁ := hh z
  rw [he,hk] at h₁
  rw [he] at hw
  linarith only [h₁,hw,kinetic_triangle ht ht x w y]

theorem FlatSheet.double (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    {ht : 0 < t} (hf : FlatSheet ν ht) :
    FlatSheet ν (add_pos ht ht) ∧ fieldBias ν (add_pos ht ht) = 2*fieldBias ν ht := by
  have he : ∀ᵐ X ∂(ν : Measure RealField), ∀ x y, pointNoise (add_pos ht ht) x y X =
      realOrigin ht X + pointNoise (lt_add_of_pos_right t ht) 0 0 X := by
    filter_upwards [h.regular,hf,(h.stationary t 0).quasiMeasurePreserving.ae hf] with X hc hl hr
    refine flat_composition ht hc.1 hl ?_
    intro x y
    rw [← translate_noise t ht,← translate_noise t ht,hr,hr]
  constructor
  · filter_upwards [he] with X hh x y
    rw [← pointNoise_zero (add_pos ht ht),hh,hh]
  rw [two_mul]
  apply h.bias_sum hp ht ht
  filter_upwards [he] with X hh
  rw [← pointNoise_zero (add_pos ht ht)]
  exact hh _ _

end FPP3
