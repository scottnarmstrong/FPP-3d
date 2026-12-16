module

public import FPP3.Marks.Lattice
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Separated classes of marks

Integer residues of both coordinates give a coloring for which equal
colors at distinct centers force a displacement of at least two widths.
-/

public section

namespace FPP3

variable {W n : ℕ} {R : ℝ} {a b : ℤ}

structure MarkGrid (W : ℕ) (R : ℝ) where
  centers : Finset BraidSpace
  color : BraidSpace → Fin (8 * W) × Fin (8 * W)
  zero : 0 ∈ centers
  cover : ∀ x, dist x 0 ≤ R + W → ∃ z ∈ centers, dist x z ≤ 2
  radius : ∀ z ∈ centers, dist z 0 ≤ R + W + 2
  card : (centers.card : ℝ) ≤ (20 * R)^2
  neighbors : ∀ z (L : ℝ), 1 ≤ L →
    ((centers.filter (fun y => dist z y ≤ L)).card : ℝ) ≤ (10 * L)^2
  separated : ∀ {z z'}, z ∈ centers → z' ∈ centers → z ≠ z' →
    color z = color z' → 2 * (W : ℝ) ≤ dist z z'

private def markResidue (hn : 0 < n) (k : ℤ) : Fin n :=
  ⟨(k % n).toNat, by
    have hh := Int.emod_lt_of_pos k (show (0 : ℤ) < n by exact_mod_cast hn)
    omega⟩

private theorem mark_residue_eq (hn : 0 < n) (h : markResidue hn a = markResidue hn b)
    (hu : |(a : ℝ) - b| < n) : a = b := by
  have hp : (0 : ℤ) < n := by exact_mod_cast hn
  have hh : b ≡ a [ZMOD (n : ℤ)] := by
    have he := congrArg Fin.val h
    change (a % n).toNat = (b % n).toNat at he
    change b % n = a % n
    have ha := Int.emod_nonneg a hp.ne'
    have hb := Int.emod_nonneg b hp.ne'
    omega
  exact sub_eq_zero.mp (Int.eq_zero_of_abs_lt_dvd hh.dvd (by exact_mod_cast hu))

private noncomputable def markColor (hW : 0 < 8 * W) (x : BraidSpace) :
    Fin (8 * W) × Fin (8 * W) :=
  (markResidue hW ⌊x 0 / 2⌋, markResidue hW ⌊x 1 / 2⌋)

private theorem mark_separated (hW : 0 < 8 * W) {z z' : BraidSpace}
    (hz : z ∈ markCenters R) (hz' : z' ∈ markCenters R) (hne : z ≠ z')
    (hc : markColor hW z = markColor hW z') : 2 * (W : ℝ) ≤ dist z z' := by
  obtain ⟨_, k, rfl⟩ := mem_markCenters.mp hz
  obtain ⟨_, j, rfl⟩ := mem_markCenters.mp hz'
  by_contra! hh
  apply hne
  apply congrArg (labelPosition 2)
  funext i
  have he : markResidue hW (k i) = markResidue hW (j i) := by
    simp [markColor, labelPosition_apply] at hc
    fin_cases i
    · exact hc.1
    exact hc.2
  apply mark_residue_eq hW he
  rw [dist_eq_norm] at hh
  have hi := (PiLp.norm_apply_le (labelPosition 2 k - labelPosition 2 j) i).trans_lt hh
  rw [PiLp.sub_apply, labelPosition_apply, labelPosition_apply, Real.norm_eq_abs,
    ← mul_sub, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hi
  push_cast
  linarith only [hi, abs_nonneg ((k i : ℝ) - j i)]

noncomputable def markGrid (hW : 128 ≤ W) (hR : (W : ℝ) ≤ R) : MarkGrid W R where
  centers := markCenters (R + W + 2)
  color := markColor (by omega)
  zero := markCenters_zero (by linarith only [hR, Nat.cast_nonneg (α := ℝ) W])
  cover := markCenters_cover
  radius _ hz := (mem_markCenters.mp hz).1
  card := by
    have h : (128 : ℝ) ≤ W := by exact_mod_cast hW
    have hr : 0 ≤ R + (W : ℝ) + 2 := by linarith only [h, hR]
    exact (markCenters_card hr).trans
      (pow_le_pow_left₀ (by positivity) (by linarith only [h, hR]) 2)
  neighbors z _ := markCenters_neighbors _ z
  separated := mark_separated _

end FPP3
