module

public import FPP3.Prism.ArrayDepth
public import FPP3.Prism.AgeStrip
public import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Partitioning doubled age windows into disjoint families
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {n t : ℝ} {C : ι → Pt 2} {m i j k : ℕ}

noncomputable def youngLevel (n : ℝ) : ℕ := scaleCount n / 16

noncomputable def ageBottom (n : ℝ) (m : ℕ) (r : ℝ) : ℝ :=
  if m < youngLevel n then r / (2:ℝ)^m else -10

noncomputable def ageWindow (C : ι → Pt 2) (t n : ℝ) (m j k : ℕ) : Set ι :=
  ↑(ageStrip C t (ageBottom n m (rowRadius n j k)) (4 * rowRadius n j k))

noncomputable def ageColor (n : ℝ) (m j : ℕ) : ℕ :=
  if m < youngLevel n then j % (m+2) else j

theorem ageColor_bound (n : ℝ) (m : ℕ) (hj : j ≤ scaleCount n) :
    ageColor n m j < 16*(m+1) := by
  unfold ageColor youngLevel
  split
  · have hh := Nat.mod_lt j (show 0 < m+2 by omega)
    omega
  omega

theorem ageColor_separation (h : i < j) (he : ageColor n m i = ageColor n m j) :
    m < youngLevel n ∧ i + (m+2) ≤ j := by
  unfold ageColor at he
  split at he
  next hm =>
    have hd : m+2 ∣ j-i := (Nat.modEq_iff_dvd' h.le).mp he
    have hh := Nat.le_of_dvd (show 0 < j-i by omega) hd
    exact ⟨hm,by omega⟩
  omega

theorem ageBottom_gap (h : i < j) (he : ageColor n m i = ageColor n m j) (k : ℕ) :
    4 * (rowRadius n i k : ℝ) ≤ ageBottom n m (rowRadius n j k) := by
  obtain ⟨hm,hh⟩ := ageColor_separation h he
  rw [ageBottom,ite_eq_left hm,le_div_iff₀ (by positivity)]
  unfold rowRadius
  push_cast
  have hp := pow_le_pow_right₀ (show (1:ℝ) ≤ 2 by norm_num) hh
  rw [pow_add,pow_add] at hp
  linarith only [mul_le_mul_of_nonneg_left hp (Nat.cast_nonneg (α := ℝ) (firstRadius n k))]

theorem ageWindow_disjoint (C : ι → Pt 2) (t : ℝ) (k : ℕ) (he : ageColor n m i = ageColor n m j)
    (h : i ≠ j) : Disjoint (ageWindow C t n m i k) (ageWindow C t n m j k) := by
  refine Set.disjoint_left.mpr fun x hx hy => ?_
  have hi := mem_ageStrip.mp hx
  have hj := mem_ageStrip.mp hy
  rcases lt_or_gt_of_ne h with h|h
  · exact (not_lt_of_ge ((ageBottom_gap h he k).trans hj.1)) hi.2
  exact (not_lt_of_ge ((ageBottom_gap h he.symm k).trans hi.1)) hj.2

end FPP3
