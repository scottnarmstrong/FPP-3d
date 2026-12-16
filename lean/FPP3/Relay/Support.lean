module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Support values of the envelope

After scaling the ordinate by `64/T²`, the eight slopes are the squares
of the integers from one to eight. We use only lower bounds on the
ordinate, so no maximizing index or measurable choice is needed.
-/

@[expose] public section

open Set

namespace FPP3

/-- A point on or above the envelope, with rank in the prescribed interval. -/
def RelayAbove (C : Fin 8 → ℝ) (U x y : ℝ) : Prop :=
  0 ≤ x ∧ x ≤ U ∧ 0 ≤ y ∧
    ∀ i : Fin 8, ((i.val : ℝ) + 1) ^ 2 * (x - C i) ≤ y

/-- Support value at slope `n²`. -/
noncomputable def relaySupport (C : Fin 8 → ℝ) (U : ℝ) (n : ℕ) : ℝ :=
  sSup {z | ∃ x y, RelayAbove C U x y ∧ z = (n : ℝ) ^ 2 * x - y}

/-- Rank at which the retained fraction takes its next step. -/
noncomputable def relayStep (C : Fin 8 → ℝ) (U : ℝ) (n : ℕ) : ℝ :=
  (relaySupport C U (n + 1) - relaySupport C U n) / (2 * (n : ℝ) + 1)

variable {C : Fin 8 → ℝ} {U x y z : ℝ}

theorem relayAbove_zero (hC : ∀ i, 0 ≤ C i) (hU : 0 ≤ U) : RelayAbove C U 0 0 := by
  refine ⟨le_rfl, hU, le_rfl, fun i => ?_⟩
  exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (sub_nonpos.mpr (hC i))

theorem RelayAbove.le_support (h : RelayAbove C U x y) (n : ℕ) :
    (n : ℝ) ^ 2 * x - y ≤ relaySupport C U n := by
  refine le_csSup ?_ ⟨x, y, h, rfl⟩
  refine ⟨(n : ℝ) ^ 2 * U, ?_⟩
  rintro _ ⟨a, b, hab, rfl⟩
  exact (sub_le_self _ hab.2.2.1).trans (mul_le_mul_of_nonneg_left hab.2.1 (sq_nonneg _))

theorem relaySupport_le (hC : ∀ i, 0 ≤ C i) (hU : 0 ≤ U) (n : ℕ)
    (h : ∀ x y, RelayAbove C U x y → (n : ℝ) ^ 2 * x - y ≤ z) :
    relaySupport C U n ≤ z := by
  refine csSup_le ⟨_, 0, 0, relayAbove_zero hC hU, rfl⟩ ?_
  rintro _ ⟨x, y, he, rfl⟩
  exact h x y he

theorem relaySupport_zero (hC : ∀ i, 0 ≤ C i) (hU : 0 ≤ U) : relaySupport C U 0 = 0 := by
  refine le_antisymm (relaySupport_le hC hU 0 fun x y h => ?_) ?_
  · simpa using h.2.2.1
  · simpa using (relayAbove_zero hC hU).le_support 0

theorem relaySupport_cost (hC : ∀ i, 0 ≤ C i) (hU : 0 ≤ U) (i : Fin 8) :
    relaySupport C U (i.val + 1) ≤ ((i.val : ℝ) + 1) ^ 2 * C i := by
  refine relaySupport_le hC hU _ fun x y h => ?_
  rw [Nat.cast_add, Nat.cast_one]
  linarith only [h.2.2.2 i]

theorem relayStep_nonneg (hC : ∀ i, 0 ≤ C i) (hU : 0 ≤ U) (n : ℕ) :
    0 ≤ relayStep C U n := by
  refine div_nonneg (sub_nonneg.mpr (relaySupport_le hC hU n fun x y h => ?_)) (by positivity)
  have he : (n : ℝ) ≤ ((n + 1 : ℕ) : ℝ) := by exact_mod_cast n.le_succ
  exact (sub_le_sub (mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (Nat.cast_nonneg n) he 2) h.1) le_rfl).trans (h.le_support (n + 1))

theorem relayStep_mono (hC : ∀ i, 0 ≤ C i) (hU : 0 ≤ U) : Monotone (relayStep C U) := by
  refine monotone_nat_of_le_succ fun n => ?_
  let a := 2 * (n : ℝ) + 1
  let b := 2 * ((n + 1 : ℕ) : ℝ) + 1
  have ha : 0 < a := by unfold a; positivity
  have hb : 0 < b := by unfold b; positivity
  have hw : relaySupport C U (n + 1) ≤
      (b * relaySupport C U n + a * relaySupport C U (n + 1 + 1)) / (a + b) := by
    refine relaySupport_le hC hU _ fun x y h => (le_div_iff₀ (add_pos ha hb)).mpr ?_
    have he : (((n + 1 : ℕ) : ℝ) ^ 2 * x - y) * (a + b) =
        b * ((n : ℝ) ^ 2 * x - y) + a * (((n + 1 + 1 : ℕ) : ℝ) ^ 2 * x - y) := by
      simp only [a, b, Nat.cast_add, Nat.cast_one]
      ring
    rw [he]
    exact add_le_add (mul_le_mul_of_nonneg_left (h.le_support n) hb.le)
      (mul_le_mul_of_nonneg_left (h.le_support (n + 1 + 1)) ha.le)
  exact (div_le_div_iff₀ ha hb).mpr (by linarith only [(le_div_iff₀ (add_pos ha hb)).mp hw])

theorem relayStep_diff (C : Fin 8 → ℝ) (U x : ℝ) (n : ℕ) :
    (2 * (n : ℝ) + 1) * (x - relayStep C U n) =
      (((n + 1 : ℕ) : ℝ) ^ 2 * x - relaySupport C U (n + 1)) -
        ((n : ℝ) ^ 2 * x - relaySupport C U n) := by
  rw [mul_sub, relayStep, mul_div_cancel₀ _ (by positivity), Nat.cast_add, Nat.cast_one]
  ring

end FPP3
