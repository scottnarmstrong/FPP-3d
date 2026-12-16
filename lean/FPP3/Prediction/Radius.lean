module

public import FPP3.Slots.Controls
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Displacement between controls of one window

Only a bounded number of steps can separate the two controls. The winning
path has bounded increments and both labels are close to its vertices.
-/

public section

namespace FPP3

variable {M N Q : ℕ} {i l : Fin M} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X : Fin M → RationalField}

theorem SlotLegal.dist_bound {G : Finset BraidSpace} {W : ℚ}
    {p : Fin (M + 1) → BraidSpace} (h : SlotLegal G W p)
    (a b : Fin (M + 1)) (hab : a ≤ b) :
    dist (p a) (p b) ≤ ((b.val - a.val : ℕ) : ℝ) * (W : ℝ) := by
  induction b using Fin.induction with
  | zero =>
    have he : a = 0 := Fin.ext (Nat.eq_zero_of_le_zero hab)
    simp [he]
  | succ b ih =>
    rcases hab.eq_or_lt with he | hlt
    · simp [he]
    have hle : a ≤ b.castSucc := Nat.le_of_lt_succ (show a.val < b.val + 1 from hlt)
    have hn : b.succ.val - a.val = b.castSucc.val - a.val + 1 :=
      Nat.succ_sub (show a.val ≤ b.val from hle)
    rw [hn, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
    exact (dist_triangle _ _ _).trans (add_le_add (ih hle) (h.2.2.2 b))

theorem WindowPlan.span (W : WindowPlan M) {c : ℕ}
    (hbox : ∀ w, (Finset.univ.filter fun k => W.box k = w).card ≤ c)
    (he : W.box i = W.box l) : l.val - i.val ≤ c := by
  rw [← Fin.card_Ico]
  refine (Finset.card_le_card ?_).trans (hbox (W.box i))
  intro k hk
  obtain ⟨hl, hu⟩ := Finset.mem_Ico.mp hk
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
    ((W.mono hu.le).trans_eq he.symm).antisymm (W.mono hl)⟩

private theorem prediction_span_power {q : ℝ} (hq : 100 ≤ q) :
    (q ^ 20 + 2) * q ≤ q ^ 22 := by
  have h : 1 ≤ q ^ 20 := one_le_pow₀ (by linarith)
  have h' : q ^ 20 + 2 ≤ q ^ 20 * q := by
    linarith only [h, mul_le_mul_of_nonneg_left hq (by linarith : 0 ≤ q ^ 20)]
  exact (mul_le_mul_of_nonneg_right h' (by linarith : 0 ≤ q)).trans_eq (by ring)

theorem SlotRow.label_dist (r : SlotRow g Z M N)
    (hQ : 100 ≤ Q) (hW : (g.W : ℝ) ≤ Q)
    (hbox : ∀ w, (Finset.univ.filter fun k => r.plan.box k = w).card ≤ Q ^ 20)
    (hil : i < l) (he : r.plan.box i = r.plan.box l)
    (hi : (r.tags.tag z).atStep X i) (hl : (r.tags.tag z').atStep X l) :
    dist (z : BraidSpace) z' ≤ (Q : ℝ) ^ 22 := by
  have hd := (g.legal X).dist_bound i.castSucc l.castSucc (Fin.le_def.mpr hil.le)
  have hspan : ((l.val - i.val : ℕ) : ℝ) ≤ (Q : ℝ) ^ 20 := by
    exact_mod_cast r.plan.span hbox he
  have hstep := hd.trans (mul_le_mul hspan hW (by exact_mod_cast g.width.le) (by positivity))
  have hi' := (r.tags.tag z).near hi |>.1
  have hl' := (r.tags.tag z').near hl |>.1
  rw [dist_comm] at hi'
  refine (dist_triangle _ (g.win X i.castSucc) _).trans ?_
  refine (add_le_add hi' ((dist_triangle _ (g.win X l.castSucc) _).trans
    (add_le_add hstep hl'))).trans ?_
  exact le_trans (by linarith only [hW, Nat.cast_nonneg (α := ℝ) Q])
    (prediction_span_power (by exact_mod_cast hQ : 100 ≤ (Q : ℝ)))

end FPP3
