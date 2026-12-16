module

public import FPP3.Slots.Row
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The first and a later control in each retained window
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M N : ℕ} {i l w v : Fin M} {j k : Fin N} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X Y : Fin M → RationalField}
variable (r : SlotRow g Z M N)


theorem SlotRow.cover (j : Fin N) (h : X ∈ r.domain) : ∃ p, X ∈ r.cell j p := by
  obtain ⟨w,hw⟩ := r.box_some j h
  obtain ⟨i,rfl,hi,z,hz⟩ := r.find_first hw
  exact ⟨(i,z),⟨⟨h,hw⟩,hi⟩,hz⟩

theorem SlotRow.unique {p q : Fin M × ↥Z} (h : X ∈ r.cell j p) (h' : X ∈ r.cell j q) :
    p = q := by
  obtain ⟨i,z⟩ := p
  obtain ⟨l,z'⟩ := q
  have he : r.plan.box i = r.plan.box l := r.box_unique h.1.1.2 h'.1.1.2
  have h₁ : i ∈ r.plan.controls r.tags.lit X (r.plan.box l) := he ▸ h.1.2.1
  have h₂ : l ∈ r.plan.controls r.tags.lit X (r.plan.box i) := he.symm ▸ h'.1.2.1
  have hi : i = l := (h.1.2.2 _ h₂).antisymm (h'.1.2.2 _ h₁)
  subst l
  exact Prod.ext rfl (SlotMarking.only h.2 h'.2)

theorem SlotRow.later_control (h : X ∈ r.cell j (i,z)) :
    ∃ l : Fin M, i < l ∧ r.plan.box i = r.plan.box l ∧ X ∈ r.tags.lit l := by
  have hh : 1 < (r.plan.controls r.tags.lit X (r.plan.box i)).card := r.hot h.1.1.2
  obtain ⟨a,ha,b,hb,hne⟩ := Finset.one_lt_card.mp hh
  have aux (l : Fin M) (hl : l ∈ r.plan.controls r.tags.lit X (r.plan.box i)) (hn : i ≠ l) :
      i < l ∧ r.plan.box i = r.plan.box l ∧ X ∈ r.tags.lit l := by
    obtain ⟨_,he,hm⟩ := r.plan.mem_controls.mp hl
    exact ⟨lt_of_le_of_ne (h.1.2.2 _ hl) hn,he.symm,hm⟩
  by_cases he : i = a
  · exact ⟨b,aux b hb (he.symm ▸ hne)⟩
  exact ⟨a,aux a ha he⟩

theorem SlotRow.controls_eq (hw : ∀ l, r.plan.box l = w → l ∈ r.plan.control →
      (X ∈ r.tags.lit l ↔ Y ∈ r.tags.lit l)) :
    r.plan.controls r.tags.lit X w = r.plan.controls r.tags.lit Y w := by
  ext l
  simp only [r.plan.mem_controls]
  by_cases he : r.plan.box l = w
  · by_cases hc : l ∈ r.plan.control
    · simp [he,hc,hw l he hc]
    simp [hc]
  simp [he]

theorem SlotRow.control_invariance
    (hw : ∀ l ∈ r.plan.control, X ∈ r.tags.lit l ↔ Y ∈ r.tags.lit l) :
    r.plan.hot r.tags.lit X = r.plan.hot r.tags.lit Y ∧
    (X ∈ r.domain ↔ Y ∈ r.domain) ∧
    (∀ j w, X ∈ r.atBox j w ↔ Y ∈ r.atBox j w) ∧
    (∀ i, X ∈ r.first i ↔ Y ∈ r.first i) := by
  have hc w := r.controls_eq (w := w) fun l _ => hw l
  have hh : r.plan.hot r.tags.lit X = r.plan.hot r.tags.lit Y := by
    ext w
    rw [r.plan.mem_hot,r.plan.mem_hot,hc w]
  exact ⟨hh,by simp only [SlotRow.domain,mem_ofPred_eq,hh],
    fun j w => by simp only [SlotRow.atBox,mem_ofPred_eq,hh],
    fun i => by simp only [SlotRow.first,mem_ofPred_eq,hc]⟩

end FPP3
