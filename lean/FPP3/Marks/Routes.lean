module

public import FPP3.Marks.Grid
public import FPP3.Slots.Track
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Counting nearby sequences of marks

Each extension uses only the marks within one step and two rounding errors
of the previous mark. The resulting bound is independent of the total
number of grid vertices.
-/

public section

namespace FPP3

variable {W M : ℕ} {R : ℝ} {G : Finset BraidSpace}

private theorem MarkGrid.choices (A : MarkGrid W R) (hW : 128 ≤ W) (x : BraidSpace) :
    (A.centers.filter (fun y => dist x y ≤ (W : ℝ) + 4)).card ≤ W^4 := by
  have hw : (128 : ℝ) ≤ W := by exact_mod_cast hW
  have hc := A.neighbors x ((W : ℝ) + 4) (by linarith only [hw])
  have ht : 10 * ((W : ℝ) + 4) ≤ (W : ℝ)^2 := by
    linarith only [hw, mul_le_mul_of_nonneg_right hw (Nat.cast_nonneg (α := ℝ) W)]
  have he := hc.trans (pow_le_pow_left₀ (by positivity) ht 2)
  rw [← pow_mul] at he
  exact_mod_cast he

private theorem MarkGrid.routes_from (A : MarkGrid W R) (hW : 128 ≤ W) (M : ℕ) (x : BraidSpace) :
    ∃ S : Finset (Fin M → ↥A.centers), S.card ≤ (W^4)^M ∧
      ∀ p : Fin (M + 1) → BraidSpace, dist x (p 0) ≤ (W : ℝ) + 2 →
        (∀ j, dist (p j) 0 ≤ R) →
        (∀ i : Fin M, dist (p i.castSucc) (p i.succ) ≤ (W : ℝ)) →
        ∃ q ∈ S, ∀ i, dist (p i.castSucc) (q i) ≤ 2 := by
  classical
  induction M generalizing x with
  | zero =>
    refine ⟨Finset.univ, by simp, ?_⟩
    exact fun _ _ _ _ => ⟨Fin.elim0, Finset.mem_univ _, fun i => Fin.elim0 i⟩
  | succ M ih =>
    choose S hS hq using ih
    let J := A.centers.filter (fun y => dist x y ≤ (W : ℝ) + 4)
    let mark : ↥J → ↥A.centers := fun y => ⟨y.val, (Finset.mem_filter.mp y.property).1⟩
    let extend (y : ↥J) (q : Fin M → ↥A.centers) : Fin (M + 1) → ↥A.centers :=
      Fin.cons (mark y) q
    refine ⟨J.attach.biUnion (fun y => (S y.val).image (extend y)), ?_, ?_⟩
    · refine Finset.card_biUnion_le.trans ?_
      have hc := Finset.sum_le_sum (s := J.attach) (fun y _ =>
        (Finset.card_image_le (s := S y.val) (f := extend y)).trans (hS y.val))
      refine hc.trans ?_
      rw [Finset.sum_const, Finset.card_attach, smul_eq_mul, pow_succ' (W^4) M]
      exact Nat.mul_le_mul_right _ (A.choices hW x)
    intro p hp hr hd
    obtain ⟨y, hy, hx⟩ := A.cover (p 0)
      ((hr 0).trans (le_add_of_nonneg_right (Nat.cast_nonneg _)))
    have hy' : y ∈ J := Finset.mem_filter.mpr ⟨hy, by
      linarith only [hp, hx, dist_triangle x (p 0) y]⟩
    have hu : dist y (p (0 : Fin (M + 1)).succ) ≤ (W : ℝ) + 2 := by
      have hh := hd 0
      rw [Fin.castSucc_zero] at hh
      rw [dist_comm] at hx
      linarith only [hx, hh, dist_triangle y (p 0) (p (0 : Fin (M + 1)).succ)]
    obtain ⟨q, hq', hq''⟩ := hq y (fun i => p i.succ) hu (fun i => hr i.succ)
      (fun i => hd i.succ)
    refine ⟨extend ⟨y, hy'⟩ q, Finset.mem_biUnion.mpr ⟨⟨y, hy'⟩, Finset.mem_attach _ _,
      Finset.mem_image.mpr ⟨q, hq', rfl⟩⟩, ?_⟩
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · simpa only [extend, Fin.cons_zero, Fin.castSucc_zero, mark] using hx
    simp only [extend, Fin.cons_succ]
    exact hq'' j

theorem MarkGrid.routes (A : MarkGrid W R) (hW : 128 ≤ W)
    (hG : ∀ x ∈ G, dist x 0 ≤ R) (M : ℕ) :
    ∃ S : Finset (Fin M → ↥A.centers), S.card ≤ (W^4)^M ∧
      ∀ p : Fin (M + 1) → BraidSpace, SlotLegal G (W : ℚ) p →
        ∃ q ∈ S, ∀ i, dist (p i.castSucc) (q i) ≤ 2 := by
  obtain ⟨S, hS, hq⟩ := A.routes_from hW M 0
  refine ⟨S, hS, ?_⟩
  rintro p ⟨hp, _, hg, hd⟩
  refine hq p (by rw [hp, dist_self]; positivity) (fun i => hG _ (hg i)) ?_
  simpa only [Rat.cast_natCast] using hd

end FPP3
