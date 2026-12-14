module

public import FPP3.Prism.Cosine
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Moving a strip by changing the plane

We give finite bounds before averaging over the other randomness. Plane
indices and ages are natural numbers. The formula for regret is used
only in the bulk, where the ages are smaller than the plane index.
-/

@[expose] public section

open Finset Real

namespace FPP3

/-- Average squared derivative per unit depth. The function w sums
squared coordinates at a single age. -/
noncomputable def stripVariance (w : ℕ → ℝ) (a r : ℕ) : ℝ :=
  (∑ j ∈ range r, w (a + j)) / (r : ℝ)

theorem stripVariance_double (w : ℕ → ℝ) (a r : ℕ) :
    stripVariance w a (r + r) = (stripVariance w a r + stripVariance w (a + r) r) / 2 := by
  unfold stripVariance
  rw [sum_range_add, Nat.cast_add]
  simp only [← Nat.add_assoc]
  rw [← add_div, ← two_mul, div_mul_eq_div_div_swap]

/-- Difference between the earlier prediction and the current prediction. -/
noncomputable def predictionRegret (H : ℕ → ℕ → ℝ) (i a : ℕ) : ℝ :=
  H (i - a) 0 - H i a

/-- The normalization S equals √(pr). -/
noncomputable def stripChange (H : ℕ → ℕ → ℝ) (i a r : ℕ) (S : ℝ) : ℝ :=
  (H i (a + r) - H i a) / S

theorem stripChange_double (H : ℕ → ℕ → ℝ) (i a r : ℕ) (p : ℝ) :
    stripChange H i a (r + r) (√(p * (↑(r + r) : ℝ))) =
      (stripChange H i a r (√(p * r)) + stripChange H i (a + r) r (√(p * r))) / √2 := by
  unfold stripChange
  rw [Nat.cast_add, show p * ((r : ℝ) + r) = 2 * (p * r) by ring,
    sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), div_mul_eq_div_div_swap, ← add_div,
    ← Nat.add_assoc]
  congr 2
  ring

theorem stripChange_move (H : ℕ → ℕ → ℝ) (i a r s : ℕ) (S : ℝ) :
    stripChange H i a r S - stripChange H (i + s) (a + s) r S =
      (predictionRegret H i a - predictionRegret H (i + s) (a + s) -
        predictionRegret H i (a + r) + predictionRegret H (i + s) (a + r + s)) / S := by
  unfold stripChange predictionRegret
  rw [Nat.add_sub_add_right, Nat.add_sub_add_right, Nat.add_right_comm a s r, ← sub_div]
  ring

noncomputable def endpointRegret (H : ℕ → ℕ → ℝ) (i a r : ℕ) : ℝ :=
  |predictionRegret H i a| + |predictionRegret H i (a + r)|

theorem cosineTest_move {T S : ℝ} (hT : 0 < T) (hS : 0 < S)
    (H : ℕ → ℕ → ℝ) (i a r s : ℕ) :
    |cosineTest T (stripChange H i a r S) - cosineTest T (stripChange H (i + s) (a + s) r S)| ≤
      2 * T / S * (endpointRegret H i a r + endpointRegret H (i + s) (a + s) r) := by
  refine (cosineTest_lipschitz hT _ _).trans ?_
  rw [stripChange_move, abs_div, abs_of_pos hS, div_mul_eq_mul_div, mul_div_assoc]
  refine mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right ?_ hS.le) (by positivity)
  unfold endpointRegret
  rw [Nat.add_right_comm a s r]
  apply abs_le.mpr
  constructor <;> linarith only [
    le_abs_self (predictionRegret H i a), neg_le_abs (predictionRegret H i a),
    le_abs_self (predictionRegret H (i + s) (a + s)), neg_le_abs (predictionRegret H (i + s) (a + s)),
    le_abs_self (predictionRegret H i (a + r)), neg_le_abs (predictionRegret H i (a + r)),
    le_abs_self (predictionRegret H (i + s) (a + r + s)),
    neg_le_abs (predictionRegret H (i + s) (a + r + s))]

/-- Translating a finite interval changes a sum by two boundary sums. -/
theorem sum_shift_boundary (f : ℕ → ℝ) (N s : ℕ) :
    (∑ j ∈ range N, f (s + j)) - (∑ j ∈ range N, f j) =
      ∑ j ∈ range s, (f (N + j) - f j) := by
  rw [sum_sub_distrib]
  have h := sum_range_add f s N
  rw [Nat.add_comm s N, sum_range_add] at h
  linarith

theorem sum_shift_bound {f : ℕ → ℝ} {N s : ℕ} {B : ℝ}
    (hf : ∀ j < N + s, 0 ≤ f j ∧ f j ≤ B) :
    |(∑ j ∈ range N, f (s + j)) - (∑ j ∈ range N, f j)| ≤ s * B := by
  rw [sum_shift_boundary]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  conv_rhs => rw [← nsmul_eq_mul, ← card_range s, ← sum_const]
  refine sum_le_sum fun j hj => ?_
  have h := mem_range.mp hj
  obtain ⟨hl, hu⟩ := hf j (h.trans_le (Nat.le_add_left _ _))
  obtain ⟨hl', hu'⟩ := hf (N + j) (Nat.add_lt_add_left h _)
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The price of moving by s and shifting the averaging interval back.
Only unshifted regrets and deterministic boundary errors remain. -/
theorem sum_cosineTest_move {T S B : ℝ} (hT : 0 < T) (hS : 0 < S)
    (H : ℕ → ℕ → ℝ) (I N a r s : ℕ)
    (hB : ∀ j < N + s, endpointRegret H (I + j) (a + s) r ≤ B) :
    |(∑ j ∈ range N, cosineTest T (stripChange H (I + j) a r S)) -
      (∑ j ∈ range N, cosineTest T (stripChange H (I + j) (a + s) r S))| ≤
      2 * T / S * ((∑ j ∈ range N, endpointRegret H (I + j) a r) +
        (∑ j ∈ range N, endpointRegret H (I + j) (a + s) r) + s * B) + s * (4 * T ^ 2) := by
  let f := fun j => cosineTest T (stripChange H (I + j) (a + s) r S)
  let g := fun j => endpointRegret H (I + j) (a + s) r
  have hf := sum_shift_bound (f := f) (N := N) (s := s) (B := 4 * T ^ 2)
    (fun j _ => ⟨cosineTest_nonneg _ _, cosineTest_le _ _⟩)
  have hg := sum_shift_bound (f := g) (N := N) (s := s) (B := B)
    (fun j hj => ⟨add_nonneg (abs_nonneg _) (abs_nonneg _), hB j hj⟩)
  refine (abs_sub_le _ (∑ j ∈ range N, f (s + j)) _).trans (add_le_add ?_ hf)
  rw [← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ j ∈ range N, 2 * T / S * (endpointRegret H (I + j) a r + g (s + j)) := by
      refine sum_le_sum fun j _ => ?_
      unfold f g
      rw [Nat.add_comm s j, ← Nat.add_assoc]
      exact cosineTest_move hT hS H (I + j) a r s
    _ ≤ _ := by
      rw [← mul_sum, sum_add_distrib]
      refine mul_le_mul_of_nonneg_left ?_ (by positivity)
      change _ ≤ _ + (∑ j ∈ range N, g j) + _
      linarith only [(abs_le.mp hg).2]

end FPP3
