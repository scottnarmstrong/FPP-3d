module

public import FPP3.Directed.NoGain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A vanishing gain forces quadratic bounds on both one-sided increments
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

noncomputable def splitRate (s t : ℝ) : ℝ := (2*s)⁻¹ + (2*t)⁻¹

theorem DirectedLaw.quadratic_increments (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hs : 0 < s) (ht : 0 < t)
    (hm : fieldBias ν hs + fieldBias ν ht ≤ fieldBias ν (add_pos hs ht))
    (z : BraidSpace) :
    (∀ᵐ X ∂(ν : Measure RealField), pointNoise hs 0 0 X - pointNoise hs 0 z X ≤
      splitRate s t * ‖z‖^2) ∧
    (∀ᵐ X ∂(ν : Measure RealField), pointNoise ht 0 0 X - pointNoise ht z 0 X ≤
      splitRate s t * ‖z‖^2) := by
  have hu := lt_add_of_pos_right s ht
  let F := pointNoise hs 0 0 - pointNoise hs 0 z
  let G := pointNoise hu 0 0 - pointNoise hu z 0
  have hf : Measurable F := (pointNoise_measurable _ _ _).sub (pointNoise_measurable _ _ _)
  have hg : Measurable G := (pointNoise_measurable _ _ _).sub (pointNoise_measurable _ _ _)
  have hh : ∀ᵐ X ∂(ν : Measure RealField), F X + G X ≤ splitRate s t * ‖z‖^2 := by
    filter_upwards [h.regular,h.no_gain hp hs ht hm] with X hX he
    have h₁ := (hX.1 0 s (s+t) hs hu 0 0).1 z
    rw [realCost_apply X (add_pos hs ht)] at h₁
    have hz : realOrigin (add_pos hs ht) X ≤
        realCost X 0 s 0 z + realCost X s (s+t) z 0 := h₁
    rw [he,← pointNoise_zero hs] at hz
    have hk : kinetic (s-0) 0 z + kinetic (s+t-s) z 0 = splitRate s t * ‖z‖^2 := by
      simp only [splitRate,kinetic,dist_zero_left,dist_zero_right,sub_zero,add_sub_cancel_left]
      ring
    simp only [F,G,Pi.sub_apply,pointNoise,noiseSheet_apply] at hz ⊢
    linarith only [hz,hk]
  have hi := h.split_differences hs hu z
  obtain ⟨hl,hl'⟩ := h.point_difference hp hs 0 z
  obtain ⟨hr,hr'⟩ := h.point_difference hp hu z 0
  refine ⟨independent_bound hi hf hg hr hr' hh,?_⟩
  have hv := independent_bound hi.symm hg hf hl hl'
    (R := splitRate s t * ‖z‖^2) (hh.mono fun X hx => by rwa [add_comm])
  have he (X : RealField) (x y : BraidSpace) :
      pointNoise hu x y (translateReal (-s) 0 X) = pointNoise ht x y X := by
    change X ⟨((s+ -s,x+0),(s+t+ -s,y+0)),_⟩ - kinetic (s+t-s) x y =
      X ⟨((0,x),(t,y)),ht⟩ - kinetic (t-0) x y
    simp only [← sub_eq_add_neg,sub_self,add_zero,add_sub_cancel_left,sub_zero]
  filter_upwards [(h.stationary (-s) 0).quasiMeasurePreserving.ae hv] with X hx
  simpa only [Pi.sub_apply,he] using hx

end FPP3
