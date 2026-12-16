module

public import FPP3.Slots.Controls
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovery of all earlier windows from one marked prefix
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M N : ℕ} {i l w v : Fin M} {j k : Fin N} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X Y : Fin M → RationalField}
variable (r : SlotRow g Z M N)


theorem SlotRow.past_eq (hx : X ∈ r.cell j (i,z)) (hy : Y ∈ r.cell k (i,z))
    (he : ∀ l ≤ i, X l = Y l) {l : Fin M} (hl : l < i) :
    g.win X l.castSucc = g.win Y l.castSucc ∧ g.win X l.succ = g.win Y l.succ := by
  have hp := SlotTag.prefix hx.2 hy.2 he
  exact ⟨hp _ (by simpa using hl.le),hp _ (by simpa using hl)⟩

theorem SlotRow.tag_eq (hx : X ∈ r.cell j (i,z)) (hy : Y ∈ r.cell k (i,z))
    (he : ∀ l ≤ i, X l = Y l) {l : Fin M} (hl : l < i) (z' : ↥Z) :
    (r.tags.tag z').atStep X l ↔ (r.tags.tag z').atStep Y l := by
  obtain ⟨ha,hb⟩ := r.past_eq hx hy he hl
  unfold SlotTag.atStep
  rw [ha,hb,he l hl.le]

theorem SlotRow.ctrl_before (hx : X ∈ r.cell j (i,z)) (hy : Y ∈ r.cell k (i,z))
    (he : ∀ l ≤ i, X l = Y l) (hw : w < r.plan.box i) :
    r.plan.controls r.tags.lit X w = r.plan.controls r.tags.lit Y w := by
  refine r.controls_eq fun l hb _ => exists_congr ?_
  exact r.tag_eq hx hy he (lt_of_not_ge fun hn => hw.not_ge (hb ▸ r.plan.mono hn))

theorem SlotRow.hot_before (hx : X ∈ r.cell j (i,z)) (hy : Y ∈ r.cell k (i,z))
    (he : ∀ l ≤ i, X l = Y l) (w : Fin M) (hw : w < r.plan.box i) :
    w ∈ r.plan.hot r.tags.lit X ↔ w ∈ r.plan.hot r.tags.lit Y := by
  rw [r.plan.mem_hot,r.plan.mem_hot,r.ctrl_before hx hy he hw]

theorem SlotRow.ordinal (hx : X ∈ r.cell j (i,z)) (hy : Y ∈ r.cell k (i,z))
    (he : ∀ l ≤ i, X l = Y l) : j = k :=
  SlotPlace.ord hx.1.1.2 hy.1.1.2 (r.hot_before hx hy he)

theorem SlotRow.earlier (hx : X ∈ r.cell k (i,z)) (hy : Y ∈ r.cell k (i,z))
    (he : ∀ l ≤ i, X l = Y l) (hj : j < k) (hc : X ∈ r.cell j (l,z')) :
    Y ∈ r.cell j (l,z') ∧ l < i := by
  have hb : r.plan.box l < r.plan.box i := r.box_lt hc.1.1.2 hx.1.1.2 hj
  have hl := lt_of_not_ge fun hn => hb.not_ge (r.plan.mono hn)
  have hc' : Y ∈ r.first l := by
    have hu : X ∈ r.first l := hc.1.2
    simpa only [SlotRow.first,mem_ofPred_eq,r.ctrl_before hx hy he hb] using hu
  exact ⟨⟨⟨⟨hy.1.1.1,SlotPlace.transfer hc.1.1.2 fun u hu =>
    r.hot_before hx hy he u (hu.trans_lt hb)⟩,hc'⟩,(r.tag_eq hx hy he hl z').mp hc.2⟩,hl⟩

noncomputable def SlotRow.list (ν : Measure RationalField) [IsProbabilityMeasure ν] :
    CutList (Measure.pi (fun _ : Fin M => ν)) N (Fin M × ↥Z) where
  domain := r.domain
  meas := r.meas
  cut p := blockCut ν p.1
  cell := r.cell
  cells := r.cell_meas
  sub _ _ _ h := h.1.1.1
  cover := fun j _ => r.cover j
  unique := r.unique
  ordinal := by
    rintro j k ⟨i,z⟩ X Y hx hy he
    exact r.ordinal hx hy ((block_keeps ν i).mp he)
  earlier := by
    rintro j k ⟨i,z⟩ X Y hj hx hy he
    have he' := (block_keeps ν i).mp he
    obtain ⟨⟨l,z'⟩,hl⟩ := r.cover j hx.1.1.1
    obtain ⟨hc,hi⟩ := r.earlier hx hy he' hj hl
    exact ⟨(l,z'),hl,hc,(block_keeps ν l).mpr fun a ha => he' _ (ha.trans hi.le)⟩

end FPP3
