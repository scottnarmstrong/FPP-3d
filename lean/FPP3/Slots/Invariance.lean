module

public import FPP3.Slots.Act
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tests leave the control windows unchanged
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M N : ℕ} {i l w v : Fin M} {j k : Fin N} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X Y : Fin M → RationalField}
variable (r : SlotRow g Z M N)


theorem SlotGrid.tag_shift (h : g.shift i X Y) (hl : l ≠ i) (T : SlotTag g (z : BraidSpace)) :
    T.atStep X l ↔ T.atStep Y l := by
  unfold SlotTag.atStep
  rw [h.1 l hl,SlotGrid.keep h.1 h.2]

theorem SlotRow.lit_shift (h : g.shift i X Y) (hl : l ≠ i) :
    X ∈ r.tags.lit l ↔ Y ∈ r.tags.lit l :=
  exists_congr fun _ => SlotGrid.tag_shift h hl _

theorem SlotRow.fixed (h : g.shift i X Y) (hi : i ∉ r.plan.control) :
    (X ∈ r.domain ↔ Y ∈ r.domain) ∧
    (∀ j w, X ∈ r.atBox j w ↔ Y ∈ r.atBox j w) ∧
    (∀ l, X ∈ r.first l ↔ Y ∈ r.first l) :=
  (r.control_invariance fun _ hl => r.lit_shift h (fun he => hi (he ▸ hl))).2

theorem SlotRow.out (hx : X ∈ r.useAt j i z) (h : g.shift i X Y) : Y ∈ r.outAt j i z := by
  have he := r.fixed h hx.2.1
  refine ⟨⟨he.1.mp hx.1.1,(he.2.1 _ _).mp hx.1.2⟩,?_⟩
  rw [mem_ofPred_eq,SlotGrid.keep h.1 h.2]
  exact ((r.tags.tag z).near hx.2.2).1

theorem SlotRow.control (hx : X ∈ r.cell j (l,z)) : l ∈ r.plan.control :=
  (r.plan.mem_controls.mp hx.1.2.1).1

theorem SlotRow.fixed_cell (h : g.shift i X Y) (hi : i ∉ r.plan.control)
    (hx : X ∈ r.cell j (l,z)) : Y ∈ r.cell j (l,z) := by
  have he := r.fixed h hi
  have hn : l ≠ i := fun e => hi (e ▸ r.control hx)
  exact ⟨⟨⟨he.1.mp hx.1.1.1,(he.2.1 _ _).mp hx.1.1.2⟩,(he.2.2 _).mp hx.1.2⟩,
    (SlotGrid.tag_shift h hn _).mp hx.2⟩

theorem SlotRow.preserve (hne : j ≠ k) (hm : r.move j X Y) (hl : X ∈ r.live k) :
    Y ∈ r.live k := by
  obtain ⟨i,z,hx,h⟩ := hm
  obtain ⟨l,z',hu⟩ := r.use_exists hl
  have he := r.fixed h hx.2.1
  have hn : l ≠ i := by
    rintro rfl
    exact hne (SlotPlace.ord hx.1.2 hu.1.2 fun _ _ => Iff.rfl)
  exact ⟨he.1.mp hx.1.1,_,(he.2.1 _ _).mp hu.1.2,l,rfl,hu.2.1,
    (r.lit_shift h hn).mp ⟨z',hu.2.2⟩⟩

theorem SlotRow.later (hjk : j < k) (hm : r.move k X Y) (hx : X ∈ r.cell j (l,z)) :
    Y ∈ r.cell j (l,z) ∧ ∀ a ≤ l, X a = Y a := by
  obtain ⟨i,_,hu,h⟩ := hm
  have hb : r.plan.box l < r.plan.box i := r.box_lt hx.1.1.2 hu.1.2 hjk
  have hi : l < i := lt_of_not_ge fun hn => hb.not_ge (r.plan.mono hn)
  exact ⟨r.fixed_cell h hu.2.1 hx,fun a ha => h.1 _ (ha.trans_lt hi).ne⟩

end FPP3
