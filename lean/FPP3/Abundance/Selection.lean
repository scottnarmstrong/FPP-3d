module

public import FPP3.Abundance.Color
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An abundant separated marking
-/

public section

open MeasureTheory Set

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

private theorem abundance_color_loss {M q w v : ℝ} (hq : 100 ≤ q) (hw : 0 ≤ w)
    (hwq : w ≤ q) (hv : 0 ≤ v) (h : M / 4 ≤ (2 * q) ^ 2 * ((8 * w) ^ 2 * v)) :
    M / q ^ 14 ≤ v := by
  have hh : 1024 ≤ q ^ 10 := calc
    1024 ≤ (100 : ℝ) ^ 2 := by norm_num
    _ ≤ q ^ 2 := pow_le_pow_left₀ (by norm_num) hq _
    _ ≤ q ^ 10 := pow_le_pow_right₀ (by linarith) (by decide)
  rw [div_le_iff₀ (by positivity)]
  calc
    M ≤ (2 * q) ^ 2 * ((8 * w) ^ 2 * v) * 4 := (div_le_iff₀ (by norm_num)).mp h
    _ ≤ (2 * q) ^ 2 * ((8 * q) ^ 2 * v) * 4 := by gcongr
    _ = 1024 * (v * q ^ 4) := by ring
    _ ≤ q ^ 10 * (v * q ^ 4) := mul_le_mul_of_nonneg_right hh (by positivity)
    _ = v * q ^ 14 := by ring

variable {M Q W : ℕ} {R H S : ℝ} {g : SlotGrid}
    (A : MarkGrid W R) (ν : Measure RationalField) [IsProbabilityMeasure ν]
local notation "P" => Measure.pi (fun _ : Fin M => ν)

/-- A single color class supplies sufficiently many marked slots in the
central price interval for the subsequent control and test allocation. -/
theorem MarkGrid.abundant (hQ : 100 ≤ Q) (hW : 128 ≤ W) (hw : W ≤ Q) (hM : 4 ≤ M)
    (he : g.W = (W : ℚ)) (hG : ∀ x ∈ g.grid, dist x 0 ≤ R) (t : ∀ z, SlotTag g z)
    (E : Fin M → BraidSpace → Set (Fin M → RationalField)) (hE : ∀ i z, MeasurableSet (E i z))
    (hb : ∀ i z, (P).real (E i z) ≤
      (2 * (Q : ℝ)) ^ 2 * (P).real (g.center S ∩ {X | (t z).atStep X i}))
    (Bad : BraidSpace → Set RationalField) (hBad : ∀ z, MeasurableSet (Bad z))
    (hb' : ∀ z, ν.real (Bad z) ≤ 1 / (W : ℝ) ^ 50)
    (hs : (P).real {X | ¬SlotSafe X g.grid g.W H S} ≤ 1 / (M : ℝ))
    (hc : ∀ X, SlotSafe X g.grid g.W H S → ∀ i : Fin M, ∀ z₀ : BraidSpace,
      dist (g.win X i.castSucc) z₀ ≤ 2 → X i ∉ Bad z₀ → ∃ z ∈ A.centers, X ∈ E i z) :
    ∃ Z : Finset BraidSpace, Z ⊆ A.centers ∧ ∃ m : SlotMarking g Z, (∀ z : ↥Z, m.tag z = t z) ∧
      (M : ℝ) / (Q : ℝ) ^ 14 ≤ ∑ i, (P).real (g.center S ∩ m.lit i) := by
  let v (i : Fin M) (z : BraidSpace) := (P).real (g.center S ∩ {X | (t z).atStep X i})
  obtain ⟨Z, hZ, m, ht, hm⟩ := A.select_color he t v
  refine ⟨Z, hZ, m, ht, ?_⟩
  have hsum : (∑ i, ∑ z ∈ Z, v i z) = ∑ i, (P).real (g.center S ∩ m.lit i) :=
    Finset.sum_congr rfl fun i _ => m.lit_mass t ht i
  rw [hsum] at hm
  have hl := A.abundant_events ν hW hM he hG E hE Bad hBad hb' hs hc
  refine abundance_color_loss (by exact_mod_cast hQ) (Nat.cast_nonneg W)
    (by exact_mod_cast hw) (Finset.sum_nonneg fun _ _ => measureReal_nonneg)
    (hl.trans (le_trans ?_ (mul_le_mul_of_nonneg_left hm (sq_nonneg _))))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun z _ => hb i z

end FPP3
