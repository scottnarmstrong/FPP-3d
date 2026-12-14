module

public import FPP3.Prism.Grid
import Mathlib.Tactic.Linarith

/-!
# A finite three-dimensional grid of noise directions

The grid is centered at the origin and uses the same mesh in each
direction. Each pair of distinct centers is separated by the mesh.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper IsotropicVariance.Paper.Proofs

namespace FPP3

abbrev BoxGrid (M : ℕ) := Tick M × Grid M

theorem boxGrid_card (M : ℕ) : Fintype.card (BoxGrid M) = (2 * M + 1) ^ 3 := by
  rw [Fintype.card_prod, grid_card, Fintype.card_fin, pow_succ' _ 2]

variable {M : ℕ} {s : ℝ}

noncomputable def boxPoint (s : ℝ) (i : BoxGrid M) : Pt 2 :=
  gridCenter s (s * tickValue i.1) i.2

noncomputable def boxCode (M : ℕ) (s : ℝ) (x : Pt 2) : BoxGrid M :=
  (meshTick M s (Pt.lon x), gridCode M s x)

theorem boxPoint_distance (hs : 0 < s) {x : Pt 2} (hx : ‖x‖ ≤ s * M) :
    dist x (boxPoint s (boxCode M s x)) ≤ 2 * s := by
  let z := boxPoint s (boxCode M s x)
  have hc (i : Fin 2) : (Pt.tr x i - Pt.tr z i) ^ 2 ≤ s ^ 2 := by
    have hh := meshTick_error hs ((Profiles.abs_tr_apply_le_norm x i).trans hx)
    exact sq_le_sq.mpr (hh.trans (le_abs_self s))
  have hl : (Pt.lon x - Pt.lon z) ^ 2 ≤ s ^ 2 := by
    have hh := meshTick_error hs ((Profiles.abs_lon_le_norm x).trans hx)
    exact sq_le_sq.mpr (hh.trans (le_abs_self s))
  have hh : dist x z ^ 2 ≤ (2 * s) ^ 2 := by
    rw [Labels.dist_sq_eq_lon_tr, EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_two]
    change (Pt.lon x - Pt.lon z) ^ 2 +
      ((Pt.tr x 0 - Pt.tr z 0) ^ 2 + (Pt.tr x 1 - Pt.tr z 1) ^ 2) ≤ _
    nlinarith only [hl, hc 0, hc 1, sq_nonneg s]
  exact le_of_sq_le_sq hh (by positivity)

theorem tick_separation (hs : 0 < s) {i j : Tick M} (h : i ≠ j) :
    s ≤ |s * tickValue i - s * tickValue j| := by
  have hh : tickValue i ≠ tickValue j := fun e => h (tickValue_injective e)
  have h₁ : (1 : ℤ) ≤ |tickValue i - tickValue j| := by
    by_contra! hsmall
    have := abs_lt.mp hsmall
    omega
  have h₂ : (1 : ℝ) ≤ |(tickValue i : ℝ) - tickValue j| := by exact_mod_cast h₁
  rw [← mul_sub, abs_mul, abs_of_pos hs]
  exact le_mul_of_one_le_right hs.le h₂

theorem boxPoint_separation (hs : 0 < s) {i j : BoxGrid M} (h : i ≠ j) :
    s ≤ dist (boxPoint s i) (boxPoint s j) := by
  by_cases h₁ : i.1 = j.1
  · have h₂ : i.2 ≠ j.2 := fun e => h (Prod.ext h₁ e)
    obtain ⟨k,hk⟩ := Function.ne_iff.mp h₂
    exact (tick_separation hs hk).trans (Labels.abs_tr_sub_le_dist (boxPoint s i) (boxPoint s j) k)
  have hh := Profiles.abs_lon_le_norm (boxPoint s i - boxPoint s j)
  rw [Pt.lon_sub, ← dist_eq_norm] at hh
  exact (tick_separation hs h₁).trans hh

end FPP3
