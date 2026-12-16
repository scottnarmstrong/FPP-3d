module

public import FPP3.Area.Separation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Positive probability of three disjoint geodesic segments
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

theorem cutArea_measurable (hs : 0 < t) (ht : t < 1) (x y z : BraidSpace) :
    Measurable (cutArea t x y z) := by
  have hm (w : BraidSpace) (i : Fin 2) :
      Measurable (fun X => (cutPoint t w X - cutPoint t x X) i) :=
    (PiLp.continuous_apply 2 (fun _ : Fin 2 => ℝ) i).measurable.comp
      ((cutPoint_measurable hs ht w).sub (cutPoint_measurable hs ht x))
  exact ((hm y 0).mul (hm z 1)).sub ((hm y 1).mul (hm z 0))

/-- The event is Borel. The quantifiers over paths occur only in the
conclusion on that event. -/
theorem DirectedLaw.cutArea_event (hd : DirectedLaw ν)
    (hs : 0 < t) (ht : t < 1) (x y z : BraidSpace) (ha : 0 ≤ a) :
    ∃ E : Set RealField, MeasurableSet E ∧
      (∀ X ∈ E, a < cutArea t x y z X ∧ ThreeSeparate t x y z X) ∧
      ∀ᵐ X ∂(ν : Measure RealField), a < cutArea t x y z X → X ∈ E := by
  let P (X : RealField) := cutArea t x y z X ≠ 0 → ThreeSeparate t x y z X
  let N := toMeasurable (ν : Measure RealField) {X | ¬P X}
  have hn : (ν : Measure RealField) N = 0 :=
    (measure_toMeasurable _).trans (ae_iff.mp (hd.cutArea_separate hs ht x y z))
  refine ⟨{X | a < cutArea t x y z X} \ N,
    (measurableSet_lt measurable_const (cutArea_measurable hs ht x y z)).diff
      (measurableSet_toMeasurable _ _),?_,?_⟩
  · intro X hx
    have hp : P X := by
      by_contra he
      exact hx.2 (subset_toMeasurable _ _ he)
    exact ⟨hx.1,hp (ha.trans_lt hx.1).ne'⟩
  · have hh : ∀ᵐ X ∂(ν : Measure RealField), X ∉ N := by simpa [ae_iff] using hn
    filter_upwards [hh] with X he
    exact fun hx => ⟨hx,he⟩

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField} {T K ρ : ℝ}

theorem SpaceTimeLimits.three_disjoint (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) (hr : Reversible ν)
    (hs : 0 < t) (ht : t < 1) (ha : 0 ≤ a) (he : a < (1-t)^2 * planarArea x y z) :
    ∃ E : Set RealField, MeasurableSet E ∧ 0 < (ν : Measure RealField) E ∧
      ∀ X ∈ E, a < cutArea t x y z X ∧ ThreeSeparate t x y z X := by
  obtain ⟨E,hm,hE,hh⟩ := (h.directed hK hν).cutArea_event hs ht x y z ha
  obtain ⟨hi,hv⟩ := h.signed_area hK hν hr hs ht x y z
  refine ⟨E,hm,?_,hE⟩
  by_contra! hz
  have hn : ∀ᵐ X ∂(ν : Measure RealField), X ∉ E := by
    simpa [ae_iff] using nonpos_iff_eq_zero.mp hz
  have hu : ∀ᵐ X ∂(ν : Measure RealField), cutArea t x y z X ≤ a := by
    filter_upwards [hn,hh] with X hx hh
    exact le_of_not_gt (fun hl => hx (hh hl))
  have hl := integral_mono_ae hi (integrable_const _) hu
  rw [hv,integral_const,probReal_univ,one_smul] at hl
  exact he.not_ge hl

end FPP3
