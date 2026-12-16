module

public import FPP3.Relay.Support
public import FPP3.Tariff.Rules
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cost and tail estimates for the eight steps

The mass bound is summation by parts. The tail bound telescopes only
over the initial segment of the steps that have been reached.
-/

public section

namespace FPP3

variable {C : Fin 8 → ℝ} {U x y : ℝ}

theorem RelayAbove.sum_steps_range (h : RelayAbove C U x y) (hC : ∀ i, 0 ≤ C i) (n : ℕ) :
    ∑ i ∈ Finset.range n, (2 * (i : ℝ) + 1) * max (x - relayStep C U i) 0 ≤ y := by
  have hU := h.1.trans h.2.1
  induction n with
  | zero => simpa using h.2.2.1
  | succ n ih =>
    rcases le_total (relayStep C U n) x with hn | hn
    · let f : ℕ → ℝ := fun i => (i : ℝ) ^ 2 * x - relaySupport C U i
      have he : ∑ i ∈ Finset.range (n + 1),
          (2 * (i : ℝ) + 1) * max (x - relayStep C U i) 0 = f (n + 1) - f 0 := by
        rw [← Finset.sum_range_sub f (n + 1)]
        refine Finset.sum_congr rfl fun i hi => ?_
        have hix := (relayStep_mono hC hU (Nat.le_of_lt_succ (Finset.mem_range.mp hi))).trans hn
        rw [max_eq_left (sub_nonneg.mpr hix)]
        exact relayStep_diff C U x i
      rw [he, show f 0 = 0 by simp [f, relaySupport_zero hC hU], sub_zero]
      exact sub_le_comm.mp (h.le_support (n + 1))
    · rw [Finset.sum_range_succ, max_eq_right (sub_nonpos.mpr hn), mul_zero, add_zero]
      exact ih

theorem RelayAbove.sum_steps (h : RelayAbove C U x y) (hC : ∀ i, 0 ≤ C i) :
    ∑ i : Fin 8, (2 * (i.val : ℝ) + 1) * max (x - relayStep C U i.val) 0 ≤ y := by
  exact (Fin.sum_univ_eq_sum_range
    (fun i => (2 * (i : ℝ) + 1) * max (x - relayStep C U i) 0) 8).trans_le
      (h.sum_steps_range hC 8)

theorem relay_step_abel (b : ℕ → ℝ) (hb : b 0 = 0) :
    (∑ i : Fin 8, (b (i.val + 1) - b i.val) / (2 * (i.val : ℝ) + 1)) / 8 =
      ∑ i : Fin 8, tariffWeight i * (b (i.val + 1) / ((i.val : ℝ) + 1) ^ 2) := by
  norm_num [Fin.sum_univ_succ, tariffWeight, hb]
  ring

theorem relayStep_cost (hC : ∀ i, 0 ≤ C i) (hU : 0 ≤ U) :
    (∑ i : Fin 8, relayStep C U i.val) / 8 ≤ ∑ i, tariffWeight i * C i := by
  unfold relayStep
  rw [relay_step_abel (relaySupport C U) (relaySupport_zero hC hU)]
  refine Finset.sum_le_sum fun i _ =>
    mul_le_mul_of_nonneg_left ((div_le_iff₀ (by positivity)).mpr ?_) (tariffWeight_pos i).le
  rw [mul_comm (C i)]
  exact relaySupport_cost hC hU i

/-- This bound uses only that each term is a fraction. The fractions need
not be ordered even on an atom at which several steps coincide. -/
theorem relay_square_fractions {n : ℕ} (f : Fin n → ℝ) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) :
    (∑ i, f i) ^ 2 ≤ ∑ i, (2 * (i.val : ℝ) + 1) * f i := by
  induction n with
  | zero => simp
  | succ n ih =>
    let g : Fin n → ℝ := fun i => f i.castSucc
    have hh := ih g (fun i => hf i.castSucc)
    have hsum : ∑ i, g i ≤ (n : ℝ) := by
      simpa using Finset.sum_le_sum (s := Finset.univ) (fun i _ => (hf (i : Fin n).castSucc).2)
    have hprod := mul_le_mul_of_nonneg_right hsum (hf (Fin.last n)).1
    have hs := mul_le_mul_of_nonneg_right (hf (Fin.last n)).2 (hf (Fin.last n)).1
    rw [Fin.sum_univ_castSucc, Fin.sum_univ_castSucc]
    simp only [Fin.val_castSucc, Fin.val_last]
    unfold g at hh hprod
    nlinarith only [hh, hprod, hs]

end FPP3
