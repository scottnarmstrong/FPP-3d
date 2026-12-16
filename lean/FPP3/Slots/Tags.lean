module

public import FPP3.Slots.Prefix
public import FPP3.Slots.GainGuard
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tags and marked steps
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}
variable {g : SlotGrid}
variable {u v : RationalField} {a b : BraidSpace} {j : Fin M}
variable {Z : Finset BraidSpace} {z : BraidSpace}

/-- Local evidence that a step can be used as a control or as a test.
Only the field on this block and the two vertices are inspected. -/
structure SlotTag (g : SlotGrid) (z : BraidSpace) where
  mark : RationalField → BraidSpace → BraidSpace → Prop
  meas : ∀ a b, MeasurableSet {u | mark u a b}
  near : ∀ {u a b}, mark u a b → dist a z ≤ (g.W : ℝ) / 3 ∧ dist b z ≤ (g.W : ℝ) / 3
  cross : ∀ {u a b c d}, mark u a b → mark u c d →
    rationalCost u (-g.W) g.W c b + rationalCost u (-g.W) g.W a d ≤
    rationalCost u (-g.W) g.W a b + rationalCost u (-g.W) g.W c d

structure SlotMarking (g : SlotGrid) (Z : Finset BraidSpace) where
  tag : ∀ z : ↥Z, SlotTag g z
  apart : ∀ z w : ↥Z, z ≠ w → 2 * (g.W : ℝ) ≤ dist (z : BraidSpace) w

variable {t : SlotMarking g Z} {k l : ↥Z}

def SlotTag.atStep (T : SlotTag g z) (X : Fin M → RationalField) (i : Fin M) : Prop :=
  T.mark (X i) (g.win X i.castSucc) (g.win X i.succ)

theorem SlotTag.step_meas (T : SlotTag g z) (i : Fin M) :
    MeasurableSet {X | T.atStep X i} :=
  g.win_meas (M := M) (A := fun x p => T.mark (x i) (p i.castSucc) (p i.succ))
    measurable_id fun _ _ => (show Measurable (fun x : Fin M → RationalField => x i) from
      measurable_pi_apply i) (T.meas _ _)

def SlotMarking.lit (t : SlotMarking g Z) (i : Fin M) : Set (Fin M → RationalField) :=
  {X | ∃ k, (t.tag k).atStep X i}

theorem SlotMarking.lit_meas (t : SlotMarking g Z) (i : Fin M) :
    MeasurableSet (t.lit i) := by
  unfold SlotMarking.lit
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun k => (t.tag k).step_meas i

theorem SlotMarking.distinct (t : SlotMarking g Z)
    (hk : dist a (k : BraidSpace) ≤ (g.W : ℝ) / 3)
    (hl : dist a (l : BraidSpace) ≤ (g.W : ℝ) / 3) : k = l := by
  by_contra hn
  have hw : (0 : ℝ) < g.W := by exact_mod_cast g.width
  have h := dist_triangle_left (k : BraidSpace) (l : BraidSpace) a
  linarith only [hk,hl,h,hw,t.apart k l hn]

theorem SlotMarking.only (hk : (t.tag k).atStep X i) (hl : (t.tag l).atStep X i) : k = l :=
  t.distinct ((t.tag k).near hk).1 ((t.tag l).near hl).1

theorem SlotTag.prefix {T : SlotTag g z} (hx : T.atStep X i) (hy : T.atStep Y i)
    (he : ∀ j ≤ i, X j = Y j) : ∀ j ≤ i.castSucc, g.win X j = g.win Y j := by
  have hx' := T.near hx
  have hy' := T.near hy
  have h : ∀ a b : BraidSpace, dist a z ≤ (g.W : ℝ) / 3 → dist b z ≤ (g.W : ℝ) / 3 →
      dist a b ≤ (g.W : ℝ) := by
    intro a b ha hb
    have hw : (0 : ℝ) < g.W := by exact_mod_cast g.width
    linarith only [ha,hb,hw,dist_triangle_right a b z]
  refine (g.winner X).prefix (g.winner Y) he
    (h _ _ hx'.1 hy'.2) (h _ _ hy'.1 hx'.2) (T.cross hx ?_)
  rw [he i le_rfl]
  exact hy

end FPP3
