module

public import FPP3.Track.CompactGrid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exceptional set of small measure for the common grid
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ}

variable {X Y : RationalField} {x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ} {i : Fin M}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}
variable {p q : Fin (M+1) → BraidSpace} {G : Finset BraidSpace}
    {U V' : Fin M → RationalField} {f g : ℕ → BraidSpace}

theorem track_law_compact (hc : ∀ᵐ X ∂ν.toMeasure, RationalComposes X)
    (hM : 1 ≤ M)
    (he : ν.toMeasure.real {X | ¬TrackChords X W M D r} ≤ (2*(M:ℝ))⁻¹) :
    ∃ E : Set RationalField, IsCompact E ∧
      (∀ X ∈ E, RationalComposes X ∧ TrackChords X W M D r) ∧
      ν.toMeasure.real Eᶜ ≤ 1 / (M:ℝ) := by
  let A := {X | ¬RationalComposes X}
  let B := {X | ¬TrackChords X W M D r}
  let F := toMeasurable ν.toMeasure (A ∪ B)
  have hF : MeasurableSet F := measurableSet_toMeasurable _ _
  have hfp : A ∪ B ⊆ F := subset_toMeasurable _ _
  have hA : ν.toMeasure.real A = 0 := by
    rw [Measure.real_def,show ν.toMeasure A = 0 from ae_iff.mp hc,ENNReal.toReal_zero]
  have hmass : ν.toMeasure.real F ≤ (2*(M:ℝ))⁻¹ := by
    have hh : ν.toMeasure.real F = ν.toMeasure.real (A ∪ B) := by
      rw [Measure.real_def,Measure.real_def,measure_toMeasurable]
    rw [hh]
    exact (measureReal_union_le A B).trans (by rw [hA,zero_add]; exact he)
  have hp : 0 < (M:ℝ) := by exact_mod_cast hM
  have hε : 0 < (2*(M:ℝ))⁻¹ := by positivity
  obtain ⟨E,hE,hk,hl⟩ := hF.compl.exists_isCompact_sdiff_lt
    (measure_ne_top ν.toMeasure _) (ENNReal.ofReal_pos.mpr hε).ne'
  refine ⟨E,hk,fun X hX => ⟨?_,?_⟩,?_⟩
  · exact of_not_not fun h => hE hX (hfp (Or.inl h))
  · exact of_not_not fun h => hE hX (hfp (Or.inr h))
  have hs : Eᶜ ⊆ F ∪ (Fᶜ \ E) := by
    intro X hX
    by_cases h : X ∈ F
    · exact Or.inl h
    exact Or.inr ⟨h,hX⟩
  have hu : ν.toMeasure.real (Fᶜ \ E) ≤ (2*(M:ℝ))⁻¹ :=
    (ENNReal.toReal_mono ENNReal.ofReal_ne_top hl.le).trans_eq (ENNReal.toReal_ofReal hε.le)
  refine (measureReal_mono hs).trans ((measureReal_union_le _ _).trans
    ((add_le_add hmass hu).trans_eq ?_))
  field_simp
  ring

theorem track_slot_failure (hi : RationalIndependent ν) (hs : RationalStationary ν)
    (hw : 0 < W) (G : Finset BraidSpace) (H S : ℝ) (M : ℕ) :
    (Measure.pi (fun _ : Fin M => ν.toMeasure)).real {U | ¬SlotSafe U G W H S} =
      ν.toMeasure.real {X | ¬SlotSafe (trackBlocks W M X) G W H S} := by
  let F := {U : Fin M → RationalField | ¬SlotSafe U G W H S}
  have hm : MeasurableSet F := (measurableSet_slotSafe W G H S hw).compl
  let f := fun (U : Fin M → RationalField) i => restrictRational (-(W:ℝ)) W (U i)
  have hf : Measurable f := Measurable.of_eval fun i =>
    (restrictRational_continuous _ _).measurable.comp (measurable_pi_apply i)
  have he : f ⁻¹' F = F := by
    ext U
    exact not_congr (track_restrict_safe hw U G H S)
  have hh := congrArg (fun μ : Measure (Fin M → RationalField) => μ F)
    (trackBlocks_law hi hs hw M)
  change ν.toMeasure.map (trackBlocks W M) F =
    (Measure.pi (fun _ : Fin M => ν.toMeasure)).map f F at hh
  rw [Measure.map_apply (trackBlocks_measurable _ _) hm,Measure.map_apply hf hm,he] at hh
  exact congrArg ENNReal.toReal hh.symm

end FPP3
