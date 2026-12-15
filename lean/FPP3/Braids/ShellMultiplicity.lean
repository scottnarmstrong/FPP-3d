module

public import FPP3.Braids.IndependentExponential
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# How many records a single bad shell can spoil
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


def shellDistance (j k : ℕ) : ℕ := (j-k)+(k-j)

theorem shellDistance_comm (j k : ℕ) : shellDistance j k = shellDistance k j :=
  Nat.add_comm _ _

theorem shellDistance_count (h : ∀ k ∈ S, shellDistance j k ≤ m) : S.card ≤ 2*m+1 := by
  have hh : S ⊆ Finset.Icc (j-m) (j+m) := by
    intro k hk
    have hu := h k hk
    rw [Finset.mem_Icc]
    unfold shellDistance at hu
    omega
  have he := Finset.card_le_card hh
  rw [Nat.card_Icc] at he
  omega

noncomputable def shellWeight (α : ℝ) (j k : ℕ) : ℝ :=
  exp (α * (2*(shellDistance j k:ℝ)+1))

theorem shellWeight_pos (α : ℝ) (j k : ℕ) : 0 < shellWeight α j k := exp_pos _

theorem shellWeight_sum (hα : 0 ≤ α) (j : ℕ) (S : Finset ℕ) :
    exp (α*(S.card:ℝ)) ≤ 1 + ∑ k ∈ S, shellWeight α j k := by
  rcases S.eq_empty_or_nonempty with h|h
  · simp [h]
  obtain ⟨k,hk,hk'⟩ := Finset.exists_max_image S (shellDistance j) h
  have he : (S.card:ℝ) ≤ 2*(shellDistance j k:ℝ)+1 := by
    exact_mod_cast shellDistance_count hk'
  have hh : exp (α*(S.card:ℝ)) ≤ shellWeight α j k :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left he hα)
  exact hh.trans ((Finset.single_le_sum (f:=shellWeight α j)
    (fun i _ => (shellWeight_pos _ _ i).le) hk).trans (le_add_of_nonneg_left zero_le_one))

end FPP3
