module

public import FPP3.Slots.Exchange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price and tie comparisons recover the past
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}
variable {g : SlotGrid}

theorem slotCode_prefix (hp : slotCode p ≤ slotCode (slotJoin i q p))
    (hq : slotCode q ≤ slotCode (slotJoin i p q)) :
    ∀ j ≤ i.castSucc, p j = q j := by
  intro j hj
  by_contra hn
  let L : Finset (Fin (M+1)) := by
    classical
    exact Finset.univ.filter fun k => p k ≠ q k
  have hm (k) : k ∈ L ↔ p k ≠ q k := by classical simp [L]
  have hL : L.Nonempty := ⟨j,(hm _).2 hn⟩
  let l := L.min' hL
  have hl : l ≤ i.castSucc := (L.min'_le j ((hm _).2 hn)).trans hj
  have hne := (hm l).1 (L.min'_mem hL)
  have he (k) (hk : k < l) : p k = q k :=
    by_contra fun h => hk.not_ge (L.min'_le _ ((hm _).2 h))
  have hs (p q : Fin (M+1) → BraidSpace) : slotCode (slotJoin i p q) l = slotCode p l :=
    congrArg (fun x : BraidSpace => toLex (fun j => x j)) (ite_eq_left hl)
  have hu (k) (hk : k < l) : slotCode (slotJoin i p q) k = slotCode q k :=
    congrArg (fun x : BraidSpace => toLex (fun j => x j))
      ((ite_eq_left (hk.le.trans hl)).trans (he k hk))
  have hv (k) (hk : k < l) : slotCode (slotJoin i q p) k = slotCode p k :=
    congrArg (fun x : BraidSpace => toLex (fun j => x j))
      ((ite_eq_left (hk.le.trans hl)).trans (he k hk).symm)
  rcases lt_trichotomy (slotCode p l) (slotCode q l) with ht|ht|ht
  · exact hq.not_gt ⟨l,hu,(hs p q).trans_lt ht⟩
  · exact hne (PiLp.ext fun k => congrFun (toLex.injective ht) k)
  exact hp.not_gt ⟨l,hv,(hs q p).trans_lt ht⟩

theorem SlotWinner.prefix (hp : SlotWinner X G W p) (hq : SlotWinner Y G W q)
    (he : ∀ j ≤ i, X j = Y j)
    (hd : dist (p i.castSucc) (q i.succ) ≤ (W : ℝ))
    (hd' : dist (q i.castSucc) (p i.succ) ≤ (W : ℝ))
    (hi : rationalCost (X i) (-W) W (q i.castSucc) (p i.succ) +
        rationalCost (X i) (-W) W (p i.castSucc) (q i.succ) ≤
      rationalCost (X i) (-W) W (p i.castSucc) (p i.succ) +
        rationalCost (X i) (-W) W (q i.castSucc) (q i.succ)) :
    ∀ j ≤ i.castSucc, p j = q j := by
  have h₁ := hp.2 _ (hq.1.join hp.1 hd')
  have h₂ := hq.2 _ (hp.1.join hq.1 hd)
  have h₃ := slotCost_join he hi
  exact slotCode_prefix (h₁.2 (by linarith only [h₁.1,h₂.1,h₃]))
    (h₂.2 (by linarith only [h₁.1,h₂.1,h₃]))

end FPP3
