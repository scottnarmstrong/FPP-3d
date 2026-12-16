module

public import FPP3.Windows.Selection
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Allocating the control slots
-/

public section

open MeasureTheory Finset

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem window_assignment {M Q : ℕ} (hQ : 100 ≤ Q) (hM : 0 < M) (hd : Q ^ 40 ∣ M)
    (hR : (M : ℝ) * (Q : ℝ) ^ 20 ≤ (2 : ℝ) ^ Q)
    {A : Fin M → Set Ω} {V : Set Ω} (hA : ∀ i, MeasurableSet (A i)) (hV : MeasurableSet V)
    (hs : (M : ℝ) / (Q : ℝ) ^ 14 ≤ ∑ i, P.real (V ∩ A i)) :
    ∃ (W : WindowPlan M) (N : ℕ), (M : ℝ) / (Q : ℝ) ^ 40 ≤ N ∧
      (∀ w : Fin M, (univ.filter fun i => W.box i = w).card ≤ Q ^ 20) ∧
      1 / (Q : ℝ) ^ 20 ≤ P.real (V ∩ {x | N ≤ (W.hot A x).card ∧
        ∀ w ∈ W.hot A x, W.test A x w}) := by
  obtain ⟨N, he⟩ := hd
  have hq : 0 < Q := by omega
  have hB : M = N * Q ^ 20 * Q ^ 20 := by rw [he]; ring
  obtain ⟨g, hg, hb, hl⟩ := window_boxes (pow_pos hq 20) hB
  let W : WindowPlan M := ⟨g, hg, ∅, Q, by omega⟩
  obtain ⟨c, hc⟩ := W.select rfl hQ hM hB rfl hR hb hl hA hV hs
  refine ⟨W.recolor c, N, ?_, hl, hc⟩
  rw [div_le_iff₀ (by positivity)]
  exact_mod_cast he.trans (mul_comm _ _) |>.le

/-- Fair, independent assignment of each slot to control or test gives
a single deterministic plan with many usable windows. -/
theorem window_allocation {n r : ℕ} (hr : 16 ≤ r) (hn : 1000 * r ≤ n)
    (hq : 100 * (n + 1) ≤ 2 ^ r) :
    let M := (2 : ℕ) ^ (1099 * n / 50)
    let Q := (2 : ℕ) ^ r
    ∀ {A : Fin M → Set Ω} {V : Set Ω}, (∀ i, MeasurableSet (A i)) → MeasurableSet V →
      (M : ℝ) / (Q : ℝ) ^ 14 ≤ ∑ i, P.real (V ∩ A i) →
      ∃ (W : WindowPlan M) (N : ℕ), (M : ℝ) / (Q : ℝ) ^ 40 ≤ N ∧
        (∀ w : Fin M, (univ.filter fun i => W.box i = w).card ≤ Q ^ 20) ∧
        1 / (Q : ℝ) ^ 20 ≤ P.real (V ∩ {x | N ≤ (W.hot A x).card ∧
          ∀ w ∈ W.hot A x, W.test A x w}) := by
  intro M Q A V hA hV hs
  have hQ : 100 ≤ Q := (show 100 ≤ (2 : ℕ) ^ 16 by decide).trans (Nat.pow_le_pow_right (by decide) hr)
  have hd : Q ^ 40 ∣ M := by
    unfold M Q
    rw [← pow_mul]
    exact pow_dvd_pow _ (by omega)
  have he : (M : ℝ) * (Q : ℝ) ^ 20 ≤ (2 : ℝ) ^ Q := by
    unfold M Q
    rw [Nat.cast_pow, Nat.cast_pow, Nat.cast_ofNat, ← pow_mul, ← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (le_trans (by omega) hq)
  exact window_assignment hQ (by unfold M; positivity) hd he hA hV hs

end FPP3
