module

public import FPP3.Prism.Grid
import Mathlib.Tactic.Linarith

/-!
# Counting mesh positions by transverse distance

A coordinate diameter bound controls the number of grid labels in a
set, with the exponent two of the transverse dimension.
-/

public section

open IsotropicVariance IsotropicVariance.Paper IsotropicVariance.Paper.Proofs Finset

namespace FPP3

variable {M N : ℕ} {S : Finset (Grid M)} {s t D : ℝ}

theorem grid_card_of_diameter (h : ∀ g ∈ S, ∀ h ∈ S, ∀ i,
    |tickValue (g i) - tickValue (h i)| ≤ (N : ℤ)) :
    S.card ≤ (2 * N + 1) ^ 2 := by
  classical
  rcases S.eq_empty_or_nonempty with rfl|⟨g, hg⟩
  · exact Nat.zero_le _
  let f : Grid M → Grid N := fun k i => clipTick N (tickValue (k i) - tickValue (g i))
  have hf (k) (hk : k ∈ S) (i) :
      tickValue (f k i) = tickValue (k i) - tickValue (g i) :=
    clipTick_value (abs_le.mp (h k hk g hg i))
  have hi : Set.InjOn f (↑S : Set _) := by
    intro k hk l hl hkl
    funext i
    apply tickValue_injective
    have he := congrArg tickValue (congrFun hkl i)
    rw [hf k hk, hf l hl] at he
    exact sub_left_inj.mp he
  rw [← grid_card N, ← card_univ]
  exact card_le_card_of_injOn f (fun _ _ => mem_univ _) hi

/-- Count candidate labels whose scaled transverse coordinates are
within D of a fixed vector. -/
theorem grid_card_in_box (hs : 0 < s) {v : Fin 2 → ℝ}
    (h : ∀ g ∈ S, ∀ i, |s * tickValue (g i) - v i| ≤ D) :
    S.card ≤ (2 * ⌈2 * D / s⌉₊ + 1) ^ 2 := by
  refine grid_card_of_diameter fun g hg k hk i => ?_
  have h₁ := abs_le.mp (h g hg i)
  have h₂ := abs_le.mp (h k hk i)
  have he : |(tickValue (g i) : ℝ) - tickValue (k i)| ≤ 2 * D / s := by
    rw [le_div_iff₀' hs, ← abs_of_pos hs, ← abs_mul, mul_sub, abs_le]
    constructor <;> linarith
  have hh := he.trans (Nat.le_ceil _)
  exact_mod_cast hh

/-- A position near a fixed transverse origin lies in a small set of codes. -/
theorem exists_inner_grid (M : ℕ) (hs : 0 < s) (D : ℝ) :
    ∃ S : Finset (Grid M), S.card ≤ (2 * ⌈2 * (D + s) / s⌉₊ + 1) ^ 2 ∧
      ∀ x : Pt 2, ‖x‖ ≤ s * M → ‖Pt.tr x‖ ≤ D → gridCode M s x ∈ S := by
  classical
  let S := Finset.univ.filter fun k : Grid M => ∀ i, |s * tickValue (k i) - 0| ≤ D + s
  refine ⟨S, grid_card_in_box (v := fun _ => 0) hs (fun _ h => (mem_filter.mp h).2), ?_⟩
  intro x hx ht
  refine mem_filter.mpr ⟨mem_univ _, fun i => ?_⟩
  have hh : |Pt.tr x i| ≤ D := by
    rw [← Real.norm_eq_abs]
    exact (PiLp.norm_apply_le (Pt.tr x) i).trans ht
  have he : |Pt.tr x i - s * tickValue (gridCode M s x i)| ≤ s :=
    meshTick_error hs ((Profiles.abs_tr_apply_le_norm x i).trans hx)
  rw [abs_le]
  constructor <;> linarith only [abs_le.mp hh, abs_le.mp he]

/-- At most a quadratic number of coarse labels can accompany any
given fine label when the positions are nearby. -/
theorem exists_grid_neighbors (M N : ℕ) (hs : 0 < s) (ht : 0 < t) (D : ℝ) :
    ∃ A : Grid M → Finset (Grid N),
      (∀ g, (A g).card ≤ (2 * ⌈2 * (D + s + t) / t⌉₊ + 1) ^ 2) ∧
      ∀ x y : Pt 2, ‖x‖ ≤ s * M → ‖y‖ ≤ t * N → dist x y ≤ D →
        gridCode N t y ∈ A (gridCode M s x) := by
  classical
  let A (g : Grid M) := Finset.univ.filter fun k : Grid N =>
    ∀ i, |t * tickValue (k i) - s * tickValue (g i)| ≤ D + s + t
  refine ⟨A, fun g => grid_card_in_box (v := fun i => s * tickValue (g i)) ht
    (fun _ h => (mem_filter.mp h).2), ?_⟩
  intro x y hx hy hd
  refine mem_filter.mpr ⟨mem_univ _, fun i => ?_⟩
  have he : |Pt.tr x i - s * tickValue (gridCode M s x i)| ≤ s :=
    meshTick_error hs ((Profiles.abs_tr_apply_le_norm x i).trans hx)
  have he' : |Pt.tr y i - t * tickValue (gridCode N t y i)| ≤ t :=
    meshTick_error ht ((Profiles.abs_tr_apply_le_norm y i).trans hy)
  have hv := (Labels.abs_tr_sub_le_dist x y i).trans hd
  rw [abs_le]
  constructor <;> linarith only [abs_le.mp he, abs_le.mp he', abs_le.mp hv]

end FPP3
