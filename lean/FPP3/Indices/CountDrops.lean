module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Counting starting points with a large drop

A separated family of bad starting points is charged to disjoint intervals.
An interval covering several points pays for all of them. The fixed allowance
C also pays for an uncontrolled increase before the first bad point.
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {p : ℕ → ℝ} {S : Finset ℕ}

/-- A grid of unit separation fits at most length plus one points in an interval. -/
theorem grid_population
    (hp : ∀ i j : ℕ, i ≤ j → (j:ℝ) - i ≤ |p j - p i|)
    (hxy : x ≤ y) (hs : ∀ i ∈ S, p i ∈ Icc x y) :
    (S.card:ℝ) ≤ y - x + 1 := by
  rcases S.eq_empty_or_nonempty with h | h
  · rw [h,Finset.card_empty,Nat.cast_zero]
    linarith
  let i := S.min' h
  let j := S.max' h
  have hi : i ∈ S := S.min'_mem h
  have hj : j ∈ S := S.max'_mem h
  have hij : i ≤ j := S.min'_le j hj
  have hsub : S ⊆ Finset.Icc i j := fun k hk =>
    Finset.mem_Icc.mpr ⟨S.min'_le k hk,S.le_max' k hk⟩
  have hcard := Finset.card_le_card hsub
  rw [Nat.card_Icc] at hcard
  have hs' : (S.card:ℝ) ≤ (j:ℝ)+1-i := by
    have hc : (S.card:ℝ) ≤ ((j+1-i:ℕ):ℝ) := by exact_mod_cast hcard
    rwa [Nat.cast_sub (hij.trans (Nat.le_succ j)),Nat.cast_succ] at hc
  have hx := hs i hi
  have hy := hs j hj
  have hab : |p j - p i| ≤ y - x := abs_sub_le_iff.mpr
    ⟨sub_le_sub hy.2 hx.1,sub_le_sub hx.2 hy.1⟩
  linarith only [hs',(hp i j hij).trans hab]

/-- Start at a point of smallest coordinate. The strict loss on its witness
interval covers all the grid points before its right end. -/
theorem count_drops
    (hp : ∀ i j : ℕ, i ≤ j → (j:ℝ) - i ≤ |p j - p i|)
    (hε : 0 < ε) (hC : 0 ≤ C) (huv : u ≤ v)
    (hF : ∀ x y, u ≤ x → x ≤ y → y ≤ v → F y - F x ≤ C)
    (hs : ∀ i ∈ S, u ≤ p i ∧
      ∃ y, p i ≤ y ∧ y ≤ v ∧ ε * (y - p i + 1) + C < F (p i) - F y) :
    ε * S.card + (F v - F u) ≤ C := by
  induction S using Finset.strongInductionOn generalizing u with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with h | h
    · simpa only [h,Finset.card_empty,Nat.cast_zero,mul_zero,zero_add] using
        hF u v le_rfl huv le_rfl
    obtain ⟨i,hi,hmin⟩ := S.exists_min_image p h
    obtain ⟨hui,y,hiy,hyv,hloss⟩ := hs i hi
    have hlt : p i < y := hiy.lt_of_ne (by
      intro he
      rw [he,sub_self,sub_self,zero_add,mul_one] at hloss
      linarith)
    let I := S.filter fun j => p j < y
    let J := S.filter fun j => ¬ p j < y
    have hj : J ⊂ S := Finset.filter_ssubset.mpr ⟨i,hi,not_not.mpr hlt⟩
    have ht := ih J hj hyv (fun x z h => hF x z (hui.trans (hiy.trans h)))
      (fun j hj => ⟨le_of_not_gt (Finset.mem_filter.mp hj).2,
        (hs j (Finset.mem_filter.mp hj).1).2⟩)
    have hcard : (I.card:ℝ) ≤ y - p i + 1 := grid_population hp hiy fun j hj =>
      ⟨hmin j (Finset.mem_filter.mp hj).1,(Finset.mem_filter.mp hj).2.le⟩
    have hsum : I.card + J.card = S.card :=
      Finset.card_filter_add_card_filter_not (s := S) (fun j => p j < y)
    rw [← hsum,Nat.cast_add,mul_add]
    linarith only [ht,hloss,hF u (p i) le_rfl hui (hiy.trans hyv),
      mul_le_mul_of_nonneg_left hcard hε.le]

theorem count_reverse_drops
    (hp : ∀ i j : ℕ, i ≤ j → (j:ℝ) - i ≤ |p j - p i|)
    (hε : 0 < ε) (hC : 0 ≤ C) (huv : u ≤ v)
    (hF : ∀ x y, u ≤ x → x ≤ y → y ≤ v → F y - F x ≤ C)
    (hs : ∀ i ∈ S, p i ≤ v ∧
      ∃ y, y ≤ p i ∧ u ≤ y ∧ ε * (p i - y + 1) + C < F y - F (p i)) :
    ε * S.card + (F v - F u) ≤ C := by
  have hp' (i j : ℕ) (h : i ≤ j) : (j:ℝ) - i ≤ |-p j - -p i| := by
    rw [neg_sub_neg,abs_sub_comm]
    exact hp i j h
  have hr (x y : ℝ) (hx : -v ≤ x) (hxy : x ≤ y) (hy : y ≤ -u) :
      -F (-y) - -F (-x) ≤ C := by
    rw [neg_sub_neg]
    exact hF _ _ (by linarith only [hy]) (neg_le_neg hxy) (by linarith only [hx])
  have hs' (i) (hi : i ∈ S) : -v ≤ -p i ∧
      ∃ y, -p i ≤ y ∧ y ≤ -u ∧ ε * (y - -p i + 1) + C < -F (- -p i) - -F (-y) := by
    obtain ⟨h,y,hy,hu,hl⟩ := hs i hi
    exact ⟨neg_le_neg h,-y,neg_le_neg hy,neg_le_neg hu,by
      rwa [neg_neg,neg_neg,neg_sub_neg,neg_sub_neg]⟩
  have hh := count_drops (F := fun x => -F (-x)) (p := fun i => -p i)
    hp' hε hC (neg_le_neg huv) hr hs'
  simpa only [neg_neg,neg_sub_neg] using hh

end FPP3
