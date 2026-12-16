module

public import FPP3.Slots.WinnerMeas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exchanging two prefixes at a single step
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}
variable {g : SlotGrid}

def slotJoin (i : Fin M) (p q : Fin (M + 1) → BraidSpace) : Fin (M + 1) → BraidSpace :=
  fun j => if j ≤ i.castSucc then p j else q j

theorem slotJoin_in {j : Fin M} (h : j < i) :
    slotJoin i p q j.castSucc = p j.castSucc ∧ slotJoin i p q j.succ = p j.succ := by
  simp [slotJoin,h,h.le]

theorem slotJoin_mid (i : Fin M) (p q : Fin (M + 1) → BraidSpace) :
    slotJoin i p q i.castSucc = p i.castSucc ∧ slotJoin i p q i.succ = q i.succ := by
  simp [slotJoin]

theorem slotJoin_out {j : Fin M} (h : i < j) :
    slotJoin i p q j.castSucc = q j.castSucc ∧ slotJoin i p q j.succ = q j.succ := by
  simp [slotJoin,h.not_ge,h.not_gt]

theorem SlotLegal.join (hp : SlotLegal G W p) (hq : SlotLegal G W q)
    (hi : dist (p i.castSucc) (q i.succ) ≤ (W : ℝ)) : SlotLegal G W (slotJoin i p q) := by
  refine ⟨?_,?_,?_,?_⟩
  · simp [slotJoin,hp.1]
  · simp [slotJoin,hq.2.1]
  · intro j
    unfold slotJoin
    split
    · exact hp.2.2.1 j
    exact hq.2.2.1 j
  intro j
  rcases lt_trichotomy j i with h|rfl|h
  · rw [(slotJoin_in h).1,(slotJoin_in h).2]
    exact hp.2.2.2 j
  · rw [(slotJoin_mid _ _ _).1,(slotJoin_mid _ _ _).2]
    exact hi
  rw [(slotJoin_out h).1,(slotJoin_out h).2]
  exact hq.2.2.2 j

theorem slotCost_join (he : ∀ j ≤ i, X j = Y j)
    (hi : rationalCost (X i) (-W) W (q i.castSucc) (p i.succ) +
        rationalCost (X i) (-W) W (p i.castSucc) (q i.succ) ≤
      rationalCost (X i) (-W) W (p i.castSucc) (p i.succ) +
        rationalCost (X i) (-W) W (q i.castSucc) (q i.succ)) :
    slotCost X W (slotJoin i q p) + slotCost Y W (slotJoin i p q) ≤
      slotCost X W p + slotCost Y W q := by
  unfold slotCost
  rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun j _ => ?_
  rcases lt_trichotomy j i with h|rfl|h
  · rw [← he j h.le,(slotJoin_in h).1,(slotJoin_in h).2,
      (slotJoin_in h).1,(slotJoin_in h).2,add_comm]
  · rw [← he _ le_rfl,(slotJoin_mid _ _ _).1,(slotJoin_mid _ _ _).2,
      (slotJoin_mid _ _ _).1,(slotJoin_mid _ _ _).2]
    exact hi
  rw [(slotJoin_out h).1,(slotJoin_out h).2,(slotJoin_out h).1,(slotJoin_out h).2]

end FPP3
