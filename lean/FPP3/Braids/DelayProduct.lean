module

public import FPP3.Braids.DelayStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positivity and growth for the delayed survival factors
-/

@[expose] public section

open Real Set Filter
namespace FPP3

variable {M e c p q u v ρ θ a b δ : ℝ} {N n k l d m : ℕ}
    {P Q F G : ℕ → ℝ}


noncomputable def delayProduct (d : ℕ) (a : ℝ) (P : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | j+1 => delayProduct d a P j - a*delayProduct d a P (j-d)*P j
termination_by j => j
decreasing_by all_goals omega

theorem delayProduct_zero (d : ℕ) (a : ℝ) (P : ℕ → ℝ) :
    delayProduct d a P 0 = 1 := by rw [delayProduct]

theorem delayProduct_succ (d : ℕ) (a : ℝ) (P : ℕ → ℝ) (j : ℕ) :
    delayProduct d a P (j+1) = delayProduct d a P j - a*delayProduct d a P (j-d)*P j := by
  rw [delayProduct]

theorem DelayStep.product_nonneg (h : DelayStep d a) (hp : ∀ j, P j ≤ 1) (n : ℕ) :
    0 ≤ delayProduct d a P n := by
  refine h.nonneg (by rw [delayProduct_zero]; norm_num) ?_ n
  intro j hj
  rw [delayProduct_succ]
  exact sub_le_sub_left (mul_le_of_le_one_right (mul_nonneg h.1.le hj) (hp j)) _

theorem DelayStep.product_anti (h : DelayStep d a) (hp : ∀ j, P j ∈ Icc (0:ℝ) 1) :
    Antitone (delayProduct d a P) := by
  refine antitone_nat_of_succ_le fun j => ?_
  rw [delayProduct_succ]
  exact sub_le_self _ (mul_nonneg (mul_nonneg h.1.le
    (h.product_nonneg (fun j => (hp j).2) _)) (hp j).1)

theorem DelayStep.product_upper (h : DelayStep d a) (hθ : 0 ≤ θ)
    (hp : ∀ j, P j ∈ Icc (-θ) 1) (n : ℕ) : delayProduct d a P n ≤ (1+θ)^n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => rw [delayProduct_zero,pow_zero]
    | succ n =>
      have he := h.product_nonneg (fun j => (hp j).2) (n-d)
      have hd := (ih (n-d) (by omega)).trans (pow_le_pow_right₀
        (by linarith only [hθ] : 1 ≤ 1+θ) (Nat.sub_le n d))
      have hh := (mul_le_of_le_one_left he (by linarith only [h.2.1] : a ≤ 1)).trans hd
      rw [delayProduct_succ,pow_succ]
      linarith only [ih n (Nat.lt_succ_self _),mul_le_mul_of_nonneg_right hh hθ,
        mul_le_mul_of_nonneg_left (hp n).1 (mul_nonneg h.1.le he)]

end FPP3
