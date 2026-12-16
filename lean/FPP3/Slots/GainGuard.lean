module

public import FPP3.Slots.Gain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# How two guard changes mark the new winner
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

theorem SlotGrid.activate (h : ∀ j, j ≠ i → X j = Y j)
    (hs : SlotSafe X g.grid g.W H S)
    (hm : ∀ a b, 0 ≤ slotGain g.W (X i) (Y i) a b)
    (hb : ∀ a b, slotGain g.W (X i) (Y i) a b ≤ 3 * H) :
    dist (g.win Y i.castSucc) (g.win Y i.succ) ≤ (g.W : ℝ) / 10 ∧
    slotGain g.W (X i) (Y i) (g.win X i.castSucc) (g.win X i.succ) ≤
      slotGain g.W (X i) (Y i) (g.win Y i.castSucc) (g.win Y i.succ) ∧
    -S - 3 * H ≤ g.price Y ∧ g.price Y ≤ S := by
  have he (p) : slotCost Y g.W p ≤ slotCost X g.W p :=
    sub_nonneg.mp ((slotCost_gain h g.W p).symm ▸ hm (p i.castSucc) (p i.succ))
  have hl (p) (hp : SlotLegal g.grid g.W p) :
      slotCost X g.W (g.win Y) ≤ slotCost X g.W p + 3 * H := by
    have hu := hb (g.win Y i.castSucc) (g.win Y i.succ)
    rw [← slotCost_gain h] at hu
    have hi : slotCost Y g.W (g.win Y) ≤ slotCost X g.W p := (g.minimum Y hp).trans (he p)
    linarith only [hu,hi]
  refine ⟨hs.2.2 _ (g.legal _) hl i,?_,?_,?_⟩
  · rw [← slotCost_gain h,← slotCost_gain h]
    exact sub_le_sub (g.minimum X (g.legal Y)) (g.minimum Y (g.legal X))
  · have hu := hb (g.win Y i.castSucc) (g.win Y i.succ)
    rw [← slotCost_gain h] at hu
    unfold SlotGrid.price
    linarith only [hu,hs.2.1 _ (g.legal Y)]
  exact ((g.minimum Y (g.legal X)).trans (he _)).trans (abs_le.mp (g.bounds hs)).2

theorem SlotGrid.short (hs : SlotSafe X g.grid g.W H S) (hH : 0 ≤ H) (i : Fin M) :
    dist (g.win X i.castSucc) (g.win X i.succ) ≤ (g.W : ℝ) / 10 :=
  hs.2.2 _ (g.legal _) (fun _ hp => (g.minimum _ hp).trans
    (le_add_of_nonneg_right (by positivity))) i

end FPP3
