module

public import FPP3.Braids.DelayStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exponential reward whose increment is covered at the earlier time
-/

@[expose] public section

open Real Set Filter
namespace FPP3

variable {M e c p q u v ρ θ a b δ : ℝ} {N n k l d m : ℕ}
    {P Q F G : ℕ → ℝ}


noncomputable def delayReward (c : ℝ) (Q : ℕ → ℝ) (n : ℕ) :=
  exp (c*∑ j ∈ Finset.range n, Q j)

theorem reward_exp_difference (u v : ℝ) :
    exp u - exp v ≤ (u-v)*exp u := by
  have hh := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (v-u)) (exp_pos u).le
  rw [← exp_add,sub_add_cancel] at hh
  linarith

theorem delayReward_mono (hc : 0 ≤ c) (hq : ∀ j, 0 ≤ Q j) :
    Monotone (delayReward c Q) := by
  refine monotone_nat_of_le_succ fun n => ?_
  rw [delayReward,delayReward,Finset.sum_range_succ,Real.exp_le_exp]
  exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (hq n)) hc

theorem delayed_sum_gap (hq : ∀ j, Q j ≤ 1) (hl : l ≤ n) :
    (∑ j ∈ Finset.range n, Q j) - ∑ j ∈ Finset.range l, Q j ≤ ((n-l:ℕ):ℝ) := by
  induction n, hl using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    rw [Finset.sum_range_succ,show n+1-l=n-l+1 by omega,Nat.cast_add,Nat.cast_one]
    linarith only [ih,hq n]

theorem DelayStep.reward_gap (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1)
    (hq : ∀ j, Q j ≤ 1) (n : ℕ) :
    delayReward (a*θ/2) Q (n+1) ≤ 2*delayReward (a*θ/2) Q (n-d) := by
  let c := a*θ/2
  have hc : 0 ≤ c := div_nonneg (mul_nonneg h.1.le hθ.1) (by norm_num)
  let u := c*∑ j ∈ Finset.range (n+1), Q j
  let v := c*∑ j ∈ Finset.range (n-d), Q j
  have hh : u-v ≤ 1/2 := by
    have hu : ((n+1-(n-d):ℕ):ℝ) ≤ (d:ℝ)+1 := by exact_mod_cast (show n+1-(n-d) ≤ d+1 by omega)
    have he := (delayed_sum_gap hq (by omega : n-d ≤ n+1)).trans hu
    have ha := mul_le_of_le_one_right h.1.le hθ.2
    unfold u v
    rw [← mul_sub]
    refine (mul_le_mul_of_nonneg_left he hc).trans ?_
    unfold c
    linarith only [h.2.1,h.2.2,ha,mul_le_mul_of_nonneg_right ha (Nat.cast_nonneg (α:=ℝ) d)]
  change exp u ≤ 2*exp v
  linarith only [reward_exp_difference u v,mul_le_mul_of_nonneg_right hh (exp_pos u).le]

theorem DelayStep.reward_increment (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1)
    (hq : ∀ j, Q j ∈ Icc (0:ℝ) 1) (n : ℕ) :
    delayReward (a*θ/2) Q (n+1) - delayReward (a*θ/2) Q n ≤
      a*θ*Q n*delayReward (a*θ/2) Q (n-d) := by
  have hh := h.reward_gap hθ (fun j => (hq j).2) n
  let c := a*θ/2
  have hc := div_nonneg (mul_nonneg h.1.le hθ.1) (by norm_num : (0:ℝ) ≤ 2)
  have he := reward_exp_difference (c*∑ j ∈ Finset.range (n+1), Q j)
    (c*∑ j ∈ Finset.range n, Q j)
  refine he.trans ?_
  rw [← mul_sub,Finset.sum_range_succ,add_sub_cancel_left]
  rw [delayReward,Finset.sum_range_succ] at hh
  have hm := mul_le_mul_of_nonneg_left hh (mul_nonneg hc (hq n).1)
  unfold c
  linarith only [hm]

end FPP3
