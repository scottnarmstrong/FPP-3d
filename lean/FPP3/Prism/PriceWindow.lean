module

public import FPP3.Prism.MassProduct
import Mathlib.Tactic.Linarith

/-!
# A price interval from two tails

A product bound for every pair of separated tails puts all but twice
the square root of that bound in an interval. Integer quantiles avoid
continuity assumptions on the price distribution.
-/

public section

open MeasureTheory Set

namespace FPP3

theorem price_window {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {Y : Ω → ℝ} {E : Set Ω} {B θ K : ℝ} (hθ : 0 ≤ θ)
    (hB : ∀ ω ∈ E, 0 ≤ Y ω ∧ Y ω ≤ B)
    (ht : ∀ r : ℝ, P.real {ω ∈ E | Y ω ≤ r} * P.real {ω ∈ E | r + K ≤ Y ω} ≤ θ ^ 2) :
    ∃ m : ℝ, P.real {ω ∈ E | Y ω ∉ Icc (m - 1) (m + K)} ≤ 2 * θ := by
  classical
  by_cases h : P.real E ≤ θ
  · exact ⟨0, (measureReal_mono (fun _ hw => hw.1)).trans (by linarith)⟩
  let Q : ℕ → Prop := fun k => θ < P.real {ω ∈ E | Y ω ≤ k}
  have hex : ∃ k, Q k := by
    obtain ⟨k, hk⟩ := exists_nat_gt B
    exact ⟨k, lt_of_lt_of_le (lt_of_not_ge h)
      (measureReal_mono (fun ω hω => ⟨hω, (hB ω hω).2.trans hk.le⟩))⟩
  let k := Nat.find hex
  have hL : P.real {ω ∈ E | Y ω < (k : ℝ) - 1} ≤ θ := by
    by_cases hk : k = 0
    · have hnil : {ω ∈ E | Y ω < (k : ℝ) - 1} = ∅ := by
        ext ω
        simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, hk, Nat.cast_zero]
        exact fun hh => by linarith only [hh.2, (hB ω hh.1).1]
      rwa [hnil, measureReal_empty]
    have hk' : 1 ≤ k := Nat.one_le_iff_ne_zero.mpr hk
    have hh := Nat.find_min hex (show k - 1 < k by omega)
    refine (measureReal_mono ?_).trans (le_of_not_gt (show ¬ θ <
      P.real {ω ∈ E | Y ω ≤ ((k - 1 : ℕ) : ℝ)} from hh))
    intro ω hω
    exact ⟨hω.1, by simpa [Nat.cast_sub hk'] using hω.2.le⟩
  have hR : P.real {ω ∈ E | (k : ℝ) + K ≤ Y ω} ≤ θ := by
    by_contra! hh
    have hk : θ < P.real {ω ∈ E | Y ω ≤ (k : ℝ)} := Nat.find_spec hex
    have hu := mul_lt_mul_of_pos_left hh (hθ.trans_lt hk)
    nlinarith only [hu, mul_le_mul_of_nonneg_right hk.le hθ, ht k]
  refine ⟨k, (measureReal_mono ?_).trans ((measureReal_union_le _ _).trans
    ((add_le_add hL hR).trans (two_mul θ).symm.le))⟩
  intro ω hω
  by_cases hω' : Y ω < (k : ℝ) - 1
  · exact Or.inl ⟨hω.1, hω'⟩
  exact Or.inr ⟨hω.1, (lt_of_not_ge (fun hh => hω.2 ⟨le_of_not_gt hω', hh⟩)).le⟩

end FPP3
