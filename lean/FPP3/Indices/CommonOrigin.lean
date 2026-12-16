module

public import FPP3.Indices.BadOrigin
public import FPP3.Scaling.DyadicSites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# One origin for every tolerance in a finite list

For tolerance h = 2⁻ⁱ choose a slope allowance h²/48. The bad grid
points occupy at most h/8 of the total length in each test. The sum
is smaller than the middle third of the interval.
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

noncomputable def slopeAllowance (i : ℕ) : ℝ := timeMesh i ^ 2 / 48

theorem slopeAllowance_pos (i) : 0 < slopeAllowance i := by
  have := timeMesh_pos i
  unfold slopeAllowance
  positivity

theorem slopeAllowance_le (i) : slopeAllowance i ≤ timeMesh i := by
  have hh := mul_le_mul_of_nonneg_left (timeMesh_le_one i) (timeMesh_pos i).le
  unfold slopeAllowance
  linarith only [hh,timeMesh_pos i]

theorem mesh_sum_le (n : ℕ) : ∑ i ∈ Finset.range n, timeMesh i ≤ 2 := by
  have h := Finset.sum_range_sub' timeMesh n
  have he (i : ℕ) : timeMesh i - timeMesh (i+1) = timeMesh i / 2 := by
    rw [timeMesh_succ]
    ring
  simp only [he,← Finset.sum_div,show timeMesh 0 = 1 by norm_num [timeMesh]] at h
  linarith only [h,timeMesh_pos n]

theorem common_origin (F : ℝ → ℝ) (C : ℕ → ℝ) (n : ℕ)
    (huv : u < v)
    (hC : ∀ i < n, 0 ≤ C i ∧ C i ≤ slopeAllowance i * (v-u))
    (hF : ∀ i < n, ∀ x y, u ≤ x → x ≤ y → y ≤ v →
      F y - F x ≤ slopeAllowance i * (y-x) + C i)
    (hwhole : ∀ i < n, -slopeAllowance i * (v-u) ≤ F v - F u) :
    ∃ x, u + (v-u)/3 ≤ x ∧ x ≤ v - (v-u)/3 ∧
      ∀ i < n, GoodOrigin F u v (C i) (timeMesh i) x := by
  classical
  let L := v-u
  let S := Finset.range ⌈L/3⌉₊
  let p (i : ℕ) := u + L/3 + i
  have hL : 0 < L := sub_pos.mpr huv
  have hp (i j : ℕ) (_ : i ≤ j) : (j:ℝ) - i ≤ |p j - p i| := by
    rw [show p j - p i = (j:ℝ)-i by unfold p; ring]
    exact le_abs_self _
  have hx (i) (hi : i ∈ S) : u + (v-u)/3 ≤ p i ∧ p i ≤ v - (v-u)/3 := by
    have hh : (i:ℝ) < (v-u)/3 := Nat.lt_ceil.mp (Finset.mem_range.mp hi)
    unfold p L
    constructor <;> linarith only [hh,Nat.cast_nonneg (α := ℝ) i]
  have hs (i) (hi : i ∈ S) : p i ∈ Icc u v := by
    obtain ⟨hl,hr⟩ := hx i hi
    constructor <;> linarith only [hl,hr,huv]
  let bad (i) := S.filter fun j => ¬ GoodOrigin F u v (C i) (timeMesh i) (p j)
  have hc (i) (hi : i ∈ Finset.range n) : ((bad i).card:ℝ) ≤ timeMesh i * L / 8 := by
    have hi' := Finset.mem_range.mp hi
    have hh := bad_origin_count hp hs (timeMesh_pos i) (slopeAllowance_pos i).le
      (slopeAllowance_le i) (hC i hi').1 huv.le (hF i hi') (hwhole i hi') (hC i hi').2
    refine (mul_le_mul_iff_right₀ (timeMesh_pos i)).mp (hh.trans_eq ?_)
    unfold slopeAllowance L
    ring
  let U := (Finset.range n).biUnion bad
  have hsum : (U.card:ℝ) ≤ L/4 := by
    have hh : (U.card:ℝ) ≤ ∑ i ∈ Finset.range n, ((bad i).card:ℝ) := by
      exact_mod_cast (Finset.card_biUnion_le (s := Finset.range n) (t := bad))
    refine hh.trans ((Finset.sum_le_sum hc).trans ?_)
    rw [← Finset.sum_div,← Finset.sum_mul]
    linarith only [mul_le_mul_of_nonneg_right (mesh_sum_le n) hL.le]
  have hnot : ¬ S ⊆ U := by
    intro he
    have h : (S.card:ℝ) ≤ L/4 := le_trans (Nat.cast_le.mpr (Finset.card_le_card he)) hsum
    rw [show S.card = ⌈L/3⌉₊ by simp [S]] at h
    linarith only [h,hL,Nat.le_ceil (L/3)]
  obtain ⟨j,hj,hnot⟩ := Finset.not_subset.mp hnot
  exact ⟨p j,(hx j hj).1,(hx j hj).2,fun i hi => of_not_not fun h =>
    hnot (Finset.mem_biUnion.mpr ⟨i,Finset.mem_range.mpr hi,Finset.mem_filter.mpr ⟨hj,h⟩⟩)⟩

end FPP3
