module

public import FPP3.Orbit.LogGrid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# What the original sequence of doublings measures
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

variable {F : ℝ → ℝ} {k u v : ℝ}

/-- Discard any doubling at which the two quantities are not both positive.
Only finitely many terms can be discarded in our application. -/
noncomputable def logDoubling (F : ℝ → ℝ) (j : ℕ) : ℝ :=
  if 0 < F (2^j) ∧ 0 < F (2^(j+1)) then log (F (2^(j+1)) / F (2^j)) else 0

noncomputable def doublingAverage (F : ℝ → ℝ) (n : ℕ) : ℝ :=
  (∑ j ∈ Finset.range n, logDoubling F j) / (n * log 2)

theorem log_doubling_sum (hp : ∀ᶠ n in atTop, 0 < F n) :
    ∃ D : ℝ, ∀ᶠ j : ℕ in atTop,
      (∑ i ∈ Finset.range j, logDoubling F i) = log (F (2^j)) + D := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp
    ((tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)).eventually hp)
  refine ⟨(∑ i ∈ Finset.range N, logDoubling F i) - log (F (2^N)),
    eventually_atTop.mpr ⟨N,?_⟩⟩
  intro j hj
  induction j, hj using Nat.le_induction with
  | base => ring
  | succ j hj ih =>
    have h := hN j hj
    have h' := hN _ (Nat.le_succ_of_le hj)
    rw [Finset.sum_range_succ,ih,logDoubling,ite_eq_left ⟨h,h'⟩,log_div h'.ne' h.ne']
    ring

theorem limit_doubling_average (hp : ∀ᶠ n in atTop, 0 < F n) :
    Tendsto (doublingAverage F) atTop (𝓝 k) ↔
      Tendsto (fun j : ℕ => log (F (2^j)) / log ((2:ℝ)^j)) atTop (𝓝 k) := by
  obtain ⟨D,hD⟩ := log_doubling_sum hp
  have ht := tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)
  have hz := (tendsto_const_nhds (x := D)).div_atTop (tendsto_log_atTop.comp ht)
  constructor
  · intro hh
    have he := hh.sub hz
    rw [sub_zero] at he
    refine he.congr' ?_
    filter_upwards [hD] with j hj
    simp only [Function.comp_apply,doublingAverage,hj,add_div,log_pow,add_sub_cancel_right]
  intro hh
  have he := hh.add hz
  rw [add_zero] at he
  refine he.congr' ?_
  filter_upwards [hD] with j hj
  simp only [Function.comp_apply,doublingAverage,hj,add_div,log_pow]

theorem dyadic_exponent_iff (hp : ∀ᶠ n in atTop, 0 < F n)
    (hl : SharpSlope (fun x => -logProfile F x) (-u))
    (hu : SharpSlope (logProfile F) v) :
    Tendsto (doublingAverage F) atTop (𝓝 k) ↔
      Tendsto (fun n => log (F n) / log n) atTop (𝓝 k) := by
  rw [limit_doubling_average hp]
  constructor
  · intro hh
    have he := grid_exponent (k := k) hl hu (log_pos (by norm_num : (1:ℝ) < 2)) (by
      refine hh.congr fun j => ?_
      rw [logProfile,← log_pow,exp_log (by positivity)])
    refine (he.comp tendsto_log_atTop).congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    simp only [Function.comp_apply,logProfile,exp_log hn]
  exact fun hh => hh.comp (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2))

end FPP3
