module

public import FPP3.Windows.Average
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting a deterministic assignment
-/

public section

open Finset MeasureTheory Real Filter

namespace FPP3

theorem window_selection_bound {Q M B N C R S T : ℝ} (hQ : 100 ≤ Q)
    (hM : 0 < M) (hC : 0 < C) (hB : M = B * Q ^ 20) (hN : B = N * Q ^ 20)
    (hR : M * Q ^ 20 ≤ R) (hS : M / Q ^ 14 ≤ S) (hT : T ≤ C / Q ^ 20)
    (h : C / 2 * S ≤ C * (B * Q + N * Q ^ 20) + M * (M * (C / R)) + M * T) :
    False := by
  have hq : 1 ≤ Q := by linarith
  have hq' := zero_lt_one.trans_le hq
  have hr := (mul_pos hM (pow_pos hq' 20)).trans_le hR
  have hb : 0 < B := pos_of_mul_pos_left (hB ▸ hM) (by positivity)
  have he : M * (C / R) ≤ C / Q ^ 20 := by
    rw [← mul_div_assoc, div_le_div_iff₀ hr (by positivity)]
    exact (le_of_eq (by ring)).trans (mul_le_mul_of_nonneg_left hR hC.le)
  have hu : M * (C / Q ^ 20) = B * C := by
    rw [hB, mul_assoc, mul_div_cancel₀ _ (by positivity)]
  have hs : B * Q ^ 6 ≤ S := by
    refine le_trans (le_of_eq ?_) hS
    rw [hB, eq_div_iff (by positivity)]
    ring
  have hf : 2 * (Q + 3) < Q ^ 6 := by
    have hh := pow_le_pow_right₀ hq (by decide : 2 ≤ 6)
    nlinarith
  have hh := h.trans (add_le_add (add_le_add le_rfl
    ((mul_le_mul_of_nonneg_left he hM.le).trans_eq hu))
    ((mul_le_mul_of_nonneg_left hT hM.le).trans_eq hu))
  rw [← hN] at hh
  have hh' := (mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ C / 2)).trans hh
  linarith only [hh', mul_lt_mul_of_pos_left hf (mul_pos hC hb)]

variable {M B N Q : ℕ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {A : Fin M → Set Ω} {V : Set Ω}

/-- At least one choice of controls gives the desired mass. -/
theorem WindowPlan.select (W : WindowPlan M) (hm : W.m = Q) (hQ : 100 ≤ Q)
    (hM : 0 < M) (hB : M = B * Q ^ 20) (hN : B = N * Q ^ 20)
    (hR : (M : ℝ) * (Q : ℝ) ^ 20 ≤ (2 : ℝ) ^ Q)
    (hb : (univ.image W.box).card ≤ B)
    (hl : ∀ w, (univ.filter fun i => W.box i = w).card ≤ Q ^ 20)
    (hA : ∀ i, MeasurableSet (A i)) (hV : MeasurableSet V)
    (hs : (M : ℝ) / (Q : ℝ) ^ 14 ≤ ∑ i, P.real (V ∩ A i)) :
    ∃ c : Finset (Fin M), 1 / (Q : ℝ) ^ 20 ≤ P.real ((W.recolor c).selected A V N) := by
  by_contra! h
  have ht := sum_le_sum (s := univ) (fun c _ => (h c).le)
  rw [sum_const, nsmul_eq_mul, card_univ, Fintype.card_finset, Fintype.card_fin,
    Nat.cast_pow, Nat.cast_ofNat, mul_one_div] at ht
  have he := W.average_mass hb hl hA hV (P := P) N
  rw [hm, Nat.cast_pow] at he
  exact window_selection_bound (by exact_mod_cast hQ) (Nat.cast_pos.mpr hM) (by positivity)
    (B := B) (N := N) (by exact_mod_cast hB) (by exact_mod_cast hN) hR hs ht he

end FPP3
