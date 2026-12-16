module

public import FPP3.Orbit.AdditiveOrbit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A one-step bound from a common long window
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

/-- A fixed additive error is harmless when the window is long. -/
theorem long_window (ha : a < c) (hb : d < b) (C : ℝ) :
    ∃ k : ℕ, 0 < k ∧ a*k ≤ c*k-C ∧ d*k+C ≤ b*k := by
  obtain ⟨k,hk⟩ := exists_nat_gt (max 0 (max (C/(c-a)) (C/(b-d))))
  rw [max_lt_iff,max_lt_iff] at hk
  have hl := (div_lt_iff₀ (sub_pos.mpr ha)).mp hk.2.1
  have hu := (div_lt_iff₀ (sub_pos.mpr hb)).mp hk.2.2
  exact ⟨k,by exact_mod_cast hk.1,by linarith only [hl],by linarith only [hu]⟩

theorem bounded_average (h : ∀ (n : ℕ) (x : E), P x → c*n-C ≤ S x n ∧ S x n ≤ d*n+C)
    (k : ℕ) :
    ∃ M : ℝ, 0 ≤ M ∧ ∀ x, P x → |orbitAverage S k x| ≤ M := by
  let f := fun j : ℕ => |c*j-C| + |d*j+C|
  refine ⟨(∑ j ∈ Finset.range k, f j)/k,by unfold f; positivity,?_⟩
  intro x hx
  rw [orbitAverage,abs_div,abs_of_nonneg (Nat.cast_nonneg k : (0:ℝ) ≤ k)]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg k)
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  refine Finset.sum_le_sum fun j _ => ?_
  obtain ⟨hl,hu⟩ := h j x hx
  unfold f
  apply abs_le.mpr
  constructor
  · linarith only [hl,neg_le_abs (c*j-C),abs_nonneg (d*j+C)]
  · linarith only [hu,le_abs_self (d*j+C),abs_nonneg (c*j-C)]

theorem AdditiveOrbit.correct (h : AdditiveOrbit P Z S) (ha : a < c) (hb : d < b)
    (hs : ∀ (n : ℕ) (x : E), P x → c*n-C ≤ S x n ∧ S x n ≤ d*n+C) :
    ∃ (k : ℕ) (M : ℝ), 0 < k ∧ 0 ≤ M ∧ CorrectedStep P Z S (orbitAverage S k) M a b := by
  obtain ⟨k,hk,hl,hu⟩ := long_window ha hb C
  obtain ⟨M,hM,hw⟩ := bounded_average hs k
  refine ⟨k,M,hk,hM,fun x hx => ⟨hw x hx,?_⟩⟩
  rw [h.average hx hk,mem_Icc]
  have hk' : (0:ℝ) < k := by positivity
  exact ⟨(le_div_iff₀ hk').mpr (hl.trans (hs k x hx).1),
    (div_le_iff₀ hk').mpr ((hs k x hx).2.trans hu)⟩

end FPP3
