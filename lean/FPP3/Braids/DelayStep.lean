module

public import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive recurrence with a fixed delay
-/

@[expose] public section

open Real Set Filter
namespace FPP3

variable {M e c p q u v ρ θ a b δ : ℝ} {N n k l d m : ℕ}
    {P Q F G : ℕ → ℝ}


def DelayStep (d : ℕ) (a : ℝ) :=
  0 < a ∧ a ≤ 1/4 ∧ 4*a*(d:ℝ) ≤ 1

theorem delay_step (d : ℕ) : ∃ a : ℝ, DelayStep d a := by
  refine ⟨1/(4*((d:ℝ)+1)),by positivity,?_,?_⟩
  · rw [div_le_iff₀ (by positivity)]
    linarith only [Nat.cast_nonneg (α:=ℝ) d]
  rw [← mul_div_assoc,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
  linarith

theorem DelayStep.half (h : DelayStep d a) (hm : m ≤ d) :
    1/2 ≤ (1-2*a)^m := by
  have hc : (m:ℝ) ≤ d := by exact_mod_cast hm
  have hb := one_add_mul_sub_le_pow (by linarith only [h.2.1] : -1 ≤ 1-2*a) m
  exact le_trans (by linarith only [h.2.2,mul_le_mul_of_nonneg_left hc h.1.le]) hb

theorem DelayStep.nonneg (h : DelayStep d a) (hF : 0 ≤ F 0)
    (hs : ∀ j, 0 ≤ F (j-d) → F j - a*F (j-d) ≤ F (j+1)) (n : ℕ) : 0 ≤ F n := by
  have hp : 0 ≤ 1-2*a := by linarith only [h.2.1]
  have hh (n : ℕ) : 0 ≤ F n ∧ ∀ l ≤ n, (1-2*a)^(n-l)*F l ≤ F n := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      cases n with
      | zero =>
        exact ⟨hF,fun l hl => by simp [Nat.eq_zero_of_le_zero hl]⟩
      | succ n =>
        have hj := ih n (Nat.lt_succ_self _)
        have hk := (ih (n-d) (by omega)).1
        have hw := (mul_le_mul_of_nonneg_right (h.half (show n-(n-d) ≤ d by omega))
          hk).trans (hj.2 (n-d) (by omega))
        have he : (1-2*a)*F n ≤ F (n+1) := by
          refine le_trans ?_ (hs n hk)
          linarith only [mul_le_mul_of_nonneg_left hw h.1.le]
        refine ⟨(mul_nonneg hp hj.1).trans he,?_⟩
        intro l hl
        rcases hl.eq_or_lt with rfl|hl
        · simp
        have hl' : l ≤ n := by omega
        rw [show n+1-l=n-l+1 by omega,pow_succ',mul_assoc]
        exact (mul_le_mul_of_nonneg_left (hj.2 l hl') hp).trans he
  exact (hh n).1

end FPP3
