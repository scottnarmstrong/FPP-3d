module

public import FPP3.Windows.Events
public import FPP3.Windows.Boxes
public import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Interval
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Positivity

/-!
# Counting the possible sets of controls

For a fixed state, each active slot belongs to half the subsets. A retained
window with no active test requires every one of its active slots to be
a control, including at least the threshold number of slots.
-/

@[expose] public section

open Finset
open scoped Classical

namespace FPP3

variable {M : ℕ} {Ω : Type*}

theorem window_filter_sum {ι : Type*} (p : ι → Prop) [DecidablePred p] (S : Finset ι) :
    ((S.filter p).card : ℝ) = ∑ i ∈ S, if p i then (1 : ℝ) else 0 := by
  rw [← sum_filter]
  simp

theorem window_supersets (S : Finset (Fin M)) :
    ((univ.filter (fun c : Finset (Fin M) => S ⊆ c)).card : ℝ) =
      (2 : ℝ) ^ M / 2 ^ S.card := by
  have he : univ.filter (fun c : Finset (Fin M) => S ⊆ c) = Finset.Icc S univ := by
    ext c
    simp
  rw [he, card_Icc_finset (subset_univ _), card_univ, Fintype.card_fin,
    eq_div_iff (by positivity), Nat.cast_pow, Nat.cast_ofNat, ← pow_add,
    Nat.sub_add_cancel (card_finset_fin_le S)]

theorem window_half (p : Fin M → Prop) [DecidablePred p] :
    (∑ c : Finset (Fin M), ((c.filter p).card : ℝ)) =
      (2 : ℝ) ^ M / 2 * (univ.filter p).card := by
  have he (c : Finset (Fin M)) :
      c.filter p = (univ.filter p).filter (fun i => ({i} : Finset (Fin M)) ⊆ c) := by
    ext i
    simp [and_comm]
  conv_lhs => arg 2; ext c; rw [he c, window_filter_sum]
  rw [sum_comm]
  have hc (i : Fin M) : (∑ c : Finset (Fin M), if ({i} : Finset (Fin M)) ⊆ c then
      (1 : ℝ) else 0) = (2 : ℝ) ^ M / 2 := by
    rw [← window_filter_sum, window_supersets, card_singleton, pow_one]
  simp_rw [hc]
  rw [sum_const, nsmul_eq_mul, mul_comm]

variable (W : WindowPlan M)

/-- Keep the ordered windows and threshold and assign a new set of controls. -/
def WindowPlan.recolor (c : Finset (Fin M)) : WindowPlan M := { W with control := c }

/-- Choices of controls for which the specified window is retained but has no test. -/
noncomputable def WindowPlan.failure (A : Fin M → Set Ω) (x : Ω) (w : Fin M) :
    Finset (Finset (Fin M)) :=
  univ.filter fun c => w ∈ (W.recolor c).hot A x ∧ ¬(W.recolor c).test A x w

theorem WindowPlan.failure_card (A : Fin M → Set Ω) (x : Ω) (w : Fin M) :
    ((W.failure A x w).card : ℝ) ≤ (2 : ℝ) ^ M / 2 ^ W.m := by
  let S := univ.filter fun i => W.box i = w ∧ x ∈ A i
  have h (c : Finset (Fin M)) (hc : c ∈ W.failure A x w) : W.m ≤ S.card ∧ S ⊆ c := by
    obtain ⟨hw, ht⟩ := (mem_filter.mp hc).2
    refine ⟨((W.recolor c).mem_hot.mp hw).trans (card_le_card ?_), ?_⟩
    · intro i hi
      exact mem_filter.mpr ⟨mem_univ i, ((W.recolor c).mem_controls.mp hi).2⟩
    · intro i hi
      obtain ⟨h₁, h₂⟩ := (mem_filter.mp hi).2
      exact of_not_not fun h' => ht ⟨i, h₁, h', h₂⟩
  rcases (W.failure A x w).eq_empty_or_nonempty with he | ⟨c, hc⟩
  · rw [he, card_empty, Nat.cast_zero]; positivity
  have hs : W.failure A x w ⊆ univ.filter (fun c : Finset (Fin M) => S ⊆ c) :=
    fun d hd => mem_filter.mpr ⟨mem_univ _, (h d hd).2⟩
  refine (Nat.cast_le.mpr (card_le_card hs)).trans ?_
  rw [window_supersets]
  exact div_le_div_of_nonneg_left (by positivity) (by positivity)
    (pow_le_pow_right₀ (by norm_num) (h c hc).1)

theorem WindowPlan.failure_union (A : Fin M → Set Ω) (x : Ω) :
    ((univ.filter (fun c : Finset (Fin M) =>
      ¬ ∀ w ∈ (W.recolor c).hot A x, (W.recolor c).test A x w)).card : ℝ) ≤
      M * ((2 : ℝ) ^ M / 2 ^ W.m) := by
  have hs : univ.filter (fun c : Finset (Fin M) =>
      ¬ ∀ w ∈ (W.recolor c).hot A x, (W.recolor c).test A x w) ⊆
      univ.biUnion (W.failure A x) := by
    intro c hc
    have hh := (mem_filter.mp hc).2
    push Not at hh
    obtain ⟨w, hw, ht⟩ := hh
    exact mem_biUnion.mpr ⟨w, mem_univ _, mem_filter.mpr ⟨mem_univ _, hw, ht⟩⟩
  have hn := (card_le_card hs).trans card_biUnion_le
  refine (Nat.cast_le.mpr hn).trans ?_
  rw [Nat.cast_sum]
  exact (sum_le_sum (fun w _ => W.failure_card A x w)).trans_eq (by simp)

end FPP3
