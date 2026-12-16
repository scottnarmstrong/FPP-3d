module

public import FPP3.Windows.Plan
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Image
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Consecutive windows of a prescribed width
-/

public section

open Finset
open scoped Classical

namespace FPP3

variable {M L B N : ℕ}

theorem window_boxes (hL : 0 < L) (hM : M = B * L) :
    ∃ g : Fin M → Fin M, Monotone g ∧ (univ.image g).card ≤ B ∧
      ∀ w, (univ.filter fun i => g i = w).card ≤ L := by
  let g : Fin M → Fin M := fun i =>
    ⟨i.val / L, (Nat.div_le_self _ _).trans_lt i.isLt⟩
  refine ⟨g, fun _ _ h => Nat.div_le_div_right h, ?_, ?_⟩
  · rw [← card_range B]
    refine card_le_card_of_injOn Fin.val ?_ (Fin.val_injective.injOn)
    intro w hw
    obtain ⟨i, _, rfl⟩ := mem_image.mp hw
    exact mem_range.mpr ((Nat.div_lt_iff_lt_mul hL).mpr (i.isLt.trans_eq hM))
  · intro w
    rw [← card_range L]
    refine card_le_card_of_injOn (fun i : Fin M => i.val % L)
      (fun i _ => mem_range.mpr (Nat.mod_lt i.val hL)) ?_
    intro i hi j hj he
    have hh : i.val / L = j.val / L := congrArg Fin.val
      ((mem_filter.mp hi).2.trans (mem_filter.mp hj).2.symm)
    change i.val % L = j.val % L at he
    apply Fin.ext
    rw [← Nat.mod_add_div i.val L, ← Nat.mod_add_div j.val L, he, hh]

variable {Ω : Type*} (W : WindowPlan M) {A : Fin M → Set Ω} {x : Ω}

theorem WindowPlan.controls_subset (A : Fin M → Set Ω) (x : Ω) (w : Fin M) :
    W.controls A x w ⊆ univ.filter (fun i => W.box i = w) := by
  intro i hi
  exact mem_filter.mpr ⟨mem_univ i, (W.mem_controls.mp hi).2.1⟩

/-- Few retained windows force the number of active controls to be small. -/
theorem WindowPlan.small_count (hB : (univ.image W.box).card ≤ B)
    (hL : ∀ w, (univ.filter fun i => W.box i = w).card ≤ L)
    (hN : (W.hot A x).card ≤ N) :
    (W.control.filter (fun i => x ∈ A i)).card ≤ B * W.m + N * L := by
  have he (w : Fin M) :
      ((W.control.filter (fun i => x ∈ A i)).filter fun i => W.box i = w) = W.controls A x w := by
    ext i
    simp only [mem_filter, W.mem_controls, and_assoc, and_left_comm, and_comm]
  have h (w : Fin M) : (W.controls A x w).card ≤ W.m + if w ∈ W.hot A x then L else 0 := by
    by_cases hw : w ∈ W.hot A x
    · rw [ite_eq_left hw]
      exact ((card_le_card (W.controls_subset A x w)).trans (hL w)).trans (Nat.le_add_left _ _)
    · rw [ite_eq_right hw, add_zero]
      exact le_of_not_ge (fun he' => hw (W.mem_hot.mpr he'))
  have hmap : Set.MapsTo W.box (W.control.filter (fun i => x ∈ A i)) (univ.image W.box) :=
    fun i _ => mem_image_of_mem W.box (mem_univ i)
  rw [card_eq_sum_card_fiberwise hmap]
  simp_rw [he]
  refine (sum_le_sum (fun w _ => h w)).trans ?_
  rw [sum_add_distrib, sum_ite_mem, sum_const, sum_const, Nat.nsmul_eq_mul, Nat.nsmul_eq_mul]
  exact Nat.add_le_add (Nat.mul_le_mul_right _ hB)
    (Nat.mul_le_mul_right _ ((card_le_card inter_subset_right).trans hN))

end FPP3
