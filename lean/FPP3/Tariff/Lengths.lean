module

public import FPP3.Tariff.Rules
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Induction on interval length and the first change

A common contraction factor works for the one-change argument and every subdivision
of the finite calculation. Increasing the price from `p` to `2p` on the left costs
a factor of 64, so a one-change price of `2^m` contributes only `64^m`.
-/

public section

namespace FPP3

theorem tariff_length_induction {P : ℝ → Prop}
    (small : ∀ m : ℝ, 0 < m → m ≤ 2 → P m)
    (step : ∀ m : ℝ, 0 < m → (∀ u : ℝ, 0 < u → u ≤ 19 / 20 → P (m * u)) → P m) :
    ∀ m : ℝ, 0 < m → P m := by
  have aux (n : ℕ) : ∀ m : ℝ, 0 < m → m ≤ (20 / 19 : ℝ)^n * 2 → P m := by
    induction n with
    | zero => simpa only [pow_zero, one_mul] using small
    | succ n ih =>
      intro m hm h
      refine step m hm fun u hu huv => ih _ (mul_pos hm hu) ?_
      calc
        m * u ≤ (20 / 19 : ℝ)^(n + 1) * 2 * (19 / 20) :=
          mul_le_mul h huv hu.le (by positivity)
        _ = (20 / 19 : ℝ)^n * 2 := by rw [pow_succ]; ring
  intro m hm
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt m (show (1 : ℝ) < 20 / 19 by norm_num)
  exact aux n m hm (hn.le.trans (le_mul_of_one_le_right (by positivity) (by norm_num)))

theorem tariff_cauchy {a b c d x y z w : ℝ} (hd : 0 ≤ d)
    (h : a^2 + b^2 + c^2 ≤ d^2) (hw : 0 ≤ w) (hs : x^2 + y^2 + z^2 = w^2) :
    a * x + b * y + c * z ≤ d * w := by
  refine le_of_sq_le_sq ?_ (mul_nonneg hd hw)
  calc
    (a * x + b * y + c * z)^2 ≤ (a^2 + b^2 + c^2) * (x^2 + y^2 + z^2) := by
      rw [← sub_nonneg]
      convert add_nonneg (add_nonneg (sq_nonneg (a*y - b*x))
        (sq_nonneg (a*z - c*x))) (sq_nonneg (b*z - c*y)) using 1
      ring
    _ ≤ (d * w)^2 := by
      rw [hs, mul_pow]
      exact mul_le_mul_of_nonneg_right h (sq_nonneg _)

theorem tariff_three_cost {A : Fin 8 → ℝ} {a j r J T R₀ q R C : ℝ}
    (hq : 0 < q) (hC : 0 ≤ C)
    (h : ((∑ i, tariffWeight i * A i) / a)^2 + (J / j / T)^2 +
      ((R₀ + q * R) / r)^2 ≤ ((1 + q) * C)^2)
    (x y z w : ℝ) (_ : 0 ≤ x) (_ : 0 ≤ y) (_ : 0 ≤ z)
    (hw : 0 ≤ w) (hs : x^2 + y^2 + z^2 = w^2) :
    (∑ i, tariffWeight i * A i) * x / a + J * y / j / T + (R₀ + q * R) * z / r ≤
      (1 + q) * C * w := by
  simpa only [div_mul_eq_mul_div] using tariff_cauchy (by positivity) h hw hs

private theorem tariff_alpha_double {p : ℝ} (hp : 50 ≤ p) (i : Fin 8) :
    2 * p ≤ tariffAlpha 1 (5 / 2) p 4 i := by
  have hi : (i.val : ℝ) + 1 ≤ 8 := by exact_mod_cast i.isLt
  have hsq := pow_le_pow_left₀ (by positivity) hi 2
  unfold tariffAlpha
  linarith only [hsq, hp]

variable {E : ℝ → ℕ → ℝ → ℝ → Prop} {p₀ : ℝ}

private theorem tariff_one_step (H : TariffRules E p₀) {p C : ℝ}
    (hp : 50 ≤ p) (hC : 2 ≤ C) (prev : ∀ m : ℝ, 0 < m → E m 1 (2 * p) C) :
    ∀ m : ℝ, 0 < m → E m 1 p (C * 64) := by
  have hp' : 0 < p := by linarith
  have hC' : 0 < C := by linarith
  apply tariff_length_induction
  · exact fun _ hm h => H.small hm h Nat.one_pos hp' (by linarith)
  intro m hm ih
  refine H.three (k := 1) (h₀ := 0) (θ := 1) (q := 5/2) (β := p) (γ := p)
    (T := 4) (A := fun _ => C) (J := C * 64) (R₀ := 0) (R := C * 64)
    (a := 1/40) (j := 7/40) (r := 4/5) hm (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) Nat.one_pos one_pos (by norm_num) hp' hp' (by norm_num)
    (fun i => (mul_pos (by norm_num) hp').trans_le (tariff_alpha_double hp i))
    (fun _ => hC'.le) (by positivity) le_rfl (by positivity) (by positivity)
    (.inl ⟨rfl, rfl, rfl⟩) ?_ (ih _ (by norm_num) (by norm_num))
    (ih _ (by norm_num) (by norm_num)) (by linarith) ?_
  · exact fun i => H.mono (prev _ (by positivity)) (tariff_alpha_double hp i) le_rfl
  · apply tariff_three_cost (by norm_num) (by positivity)
    rw [← Finset.sum_mul, sum_tariffWeight]
    nlinarith only [sq_nonneg C]

theorem TariffRules.one_change (H : TariffRules E p₀) {n : ℕ} (h : p₀ ≤ 2^n) :
    ∀ (p : ℝ), 50 ≤ p → ∀ m : ℝ, 0 < m → E m 1 p (2 * 64^n) := by
  suffices aux : ∀ (d : ℕ) (p : ℝ), 50 ≤ p → p₀ ≤ 2^d * p →
      ∀ m : ℝ, 0 < m → E m 1 p (2 * 64^d) from
    fun p hp => aux n p hp (h.trans (le_mul_of_one_le_right (by positivity) (by linarith)))
  intro d
  induction d with
  | zero =>
    intro p hp h' m hm
    rw [pow_zero, one_mul] at h'
    exact H.unit hm (by linarith) h' (by norm_num)
  | succ d ih =>
    intro p hp h'
    rw [pow_succ, ← mul_assoc]
    rw [pow_succ, mul_assoc] at h'
    exact tariff_one_step H hp
      (le_mul_of_one_le_right (by norm_num) (one_le_pow₀ (by norm_num)))
      (ih (2 * p) (by linarith) h')

end FPP3
