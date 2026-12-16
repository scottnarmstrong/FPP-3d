module

public import FPP3.Layer.Data
import Mathlib.Tactic.Linarith

/-!
# Time locality of the failure tests

Both the chord tests and every action entering the meeting test read
only steps contained in the layer.
-/

public section

open MeasureTheory Set

namespace FPP3

variable {X : RationalField} {i : RationalStep} {o : ℚ} {B v u r s t : ℝ}

theorem layer_exterior_restriction (E : Set BraidSpace) (hd : t ≤ u ∨ r ≤ s) :
    Measurable[exteriorInfo s t E] (restrictRational u r) := by
  let : MeasurableSpace RationalField := exteriorInfo s t E
  refine Measurable.of_eval fun i => ?_
  by_cases h : u ≤ stepStart i ∧ stepEnd i ≤ r
  · have hh : Disjoint (Ioo s t) (Ioo (stepStart i) (stepEnd i)) := by
      apply disjoint_left.mpr
      intro x hx hy
      rcases hd with hl | hr
      · linarith only [hx.2, hy.1, h.1, hl]
      linarith only [hx.1, hy.2, h.2, hr]
    simp_rw [restrictRational_eq h.1 h.2]
    intro A hA
    exact (le_sup_left : MeasurableSpace.generateFrom (outsideEvents s t) ≤ exteriorInfo s t E)
      _ (MeasurableSpace.measurableSet_generateFrom ⟨i, hh, A, hA, rfl⟩)
  simp_rw [restrictRational_zero h]
  exact measurable_const

theorem layer_translate_restrict (s t : ℝ) (z : BraidSpace) (X : RationalField) :
    restrictRational s t (translateRational 0 z X) =
      translateRational 0 z (restrictRational s t X) := by
  funext i
  have he : translateStep 0 i = i := Subtype.ext (Prod.ext (add_zero _) (add_zero _))
  by_cases hh : s ≤ stepStart i ∧ stepEnd i ≤ t
  · rw [restrictRational_eq hh.1 hh.2, translateRational, translateRational, he,
      restrictRational_eq hh.1 hh.2]
  rw [restrictRational_zero hh, translateRational, he, restrictRational_zero hh]
  rfl

private theorem layer_fast_track (hi : i ∈ stepsAt o) (w : RationalTrajectory) :
    FastTrack (restrictRational o (o + 1 : ℚ) X) i B v w ↔ FastTrack X i B v w := by
  have he : ∀ l ∈ Icc i.val.1 i.val.2, (o : ℝ) ≤ l ∧ (l : ℝ) ≤ (o + 1 : ℚ) :=
    fun l hl => ⟨by exact_mod_cast hi.1.trans hl.1, by exact_mod_cast hl.2.trans hi.2⟩
  exact and_congr_right (fun _ => action_restrict he _ _ _ _ _)

private theorem layer_meeting :
    FastMeeting (restrictRational o (o + 1 : ℚ) X) o B v ↔ FastMeeting X o B v := by
  unfold FastMeeting
  refine forall_congr' fun i => forall_congr' fun hi => forall_congr' fun j =>
    forall_congr' fun hj => forall_congr' fun w => forall_congr' fun w' => ?_
  rw [layer_fast_track hi, layer_fast_track hj]

private theorem layer_chord (p : WindowChord o B) :
    chordValue p (restrictRational o (o + 1 : ℚ) X) = chordValue p X := by
  unfold chordValue rationalCorrection
  rw [restrictRational_eq (by unfold stepStart; exact_mod_cast p.property.1.1)
    (by unfold stepEnd; exact_mod_cast p.property.1.2)]

private theorem layer_test (p : ChordTest o B) :
    testValue p (restrictRational o (o + 1 : ℚ) X) = testValue p X := by
  cases p with
  | inl p => exact layer_chord p
  | inr p => exact congrArg₂ (· + ·) (layer_chord p.val.1) (layer_chord p.val.2)

theorem layer_failure_restrict (o : ℚ) (H ε ζ : ℝ) :
    restrictRational o (o + 1 : ℚ) ⁻¹' fastFailure o H ε ζ = fastFailure o H ε ζ := by
  ext X
  simp only [mem_preimage, fastFailure, mem_union, fastViolation_eq, mem_ofPred_eq,
    layer_meeting, layer_test]

end FPP3
