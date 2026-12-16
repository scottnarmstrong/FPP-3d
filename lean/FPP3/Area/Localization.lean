module

public import FPP3.Area.Positive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A probability bound with the exceptional contribution retained
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- A good set G may impose further conditions on the entire field.
The estimate only charges the area outside G. -/
theorem DirectedLaw.cutArea_local (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < t) (ht : t < 1) (x y z : BraidSpace) (ha : 0 ≤ a)
    {G : Set RealField} (hg : MeasurableSet G) (hx : ∀ X ∈ G, cutArea t x y z X ≤ b) :
    ∃ E : Set RealField, MeasurableSet E ∧ E ⊆ G ∧
      (∀ X ∈ E, a < cutArea t x y z X ∧ ThreeSeparate t x y z X) ∧
      (1-t)^2 * planarArea x y z ≤ a + (ν : Measure RealField).real E * b +
        ∫ X in Gᶜ, cutArea t x y z X ∂(ν : Measure RealField) := by
  obtain ⟨S,hm,hw,hh⟩ := hd.cutArea_event hs ht x y z ha
  let E := S ∩ G
  have he := hm.inter hg
  refine ⟨E,he,inter_subset_right,fun X h => hw X h.1,?_⟩
  have h₁ : Integrable (fun _ : RealField => a) (ν : Measure RealField) := integrable_const _
  have h₂ : Integrable (E.indicator (fun _ => b)) (ν : Measure RealField) :=
    (integrable_const _).indicator he
  have h₃ := hd.cutArea_integrable hr hi hs ht x y z
  have hl : ∀ᵐ X ∂(ν : Measure RealField), cutArea t x y z X ≤
      a + E.indicator (fun _ => b) X + Gᶜ.indicator (cutArea t x y z) X := by
    filter_upwards [hh] with X hh
    by_cases h : X ∈ G
    · rw [indicator_of_notMem (notMem_compl_iff.mpr h),add_zero]
      by_cases hlt : a < cutArea t x y z X
      · rw [indicator_of_mem (show X ∈ E from ⟨hh hlt,h⟩)]
        exact (hx X h).trans (le_add_of_nonneg_left ha)
      rw [indicator_of_notMem (show X ∉ E from fun he => hlt (hw X he.1).1),add_zero]
      exact le_of_not_gt hlt
    · rw [indicator_of_mem (show X ∈ Gᶜ from h),
        indicator_of_notMem (show X ∉ E from fun he => h he.2),add_zero]
      exact le_add_of_nonneg_left ha
  have hh' := integral_mono_ae h₃ (cut_integrable_add (cut_integrable_add h₁ h₂)
    (h₃.indicator hg.compl)) hl
  rw [hd.cutArea_mean hr hi hs ht,integral_add (cut_integrable_add h₁ h₂)
    (h₃.indicator hg.compl),integral_add h₁ h₂,integral_const,probReal_univ,one_smul,
    integral_indicator_const _ he,smul_eq_mul,integral_indicator hg.compl] at hh'
  exact hh'

end FPP3
