module

public import FPP3.Braids.SignedGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mesh nodes and supports at the two boundary times
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}


def hatTime (N j : ℕ) : ℚ := uniformTimes 0 1 N (min j N)

theorem hatTime_zero (N : ℕ) : hatTime N 0 = 0 := by
  simp only [hatTime,Nat.zero_min,uniformTimes_zero]

theorem hatTime_end (hN : 0 < N) (hj : N ≤ j) : hatTime N j = 1 := by
  rw [hatTime,min_eq_right hj,uniformTimes_end _ _ hN]

theorem hatTime_mem (hN : 0 < N) (j : ℕ) : hatTime N j ∈ Icc (0:ℚ) 1 :=
  uniformTimes_mem zero_lt_one hN (min_le_right _ _)

theorem hatTime_mono (hN : 0 < N) : Monotone (hatTime N) :=
  fun _ _ h => (uniformTimes_strict zero_lt_one hN).monotone (min_le_min h le_rfl)

theorem hatTime_strict (hj : j < N) : hatTime N j < hatTime N (j+1) := by
  rw [hatTime,hatTime,min_eq_left hj.le,min_eq_left hj]
  exact uniformTimes_strict zero_lt_one (Nat.zero_lt_of_lt hj) (Nat.lt_succ_self _)

theorem hatTime_step (hj : j < N) :
    (hatTime N (j+1) : ℝ) - hatTime N j = 1/(N:ℝ) := by
  rw [hatTime,hatTime,min_eq_left hj.le,min_eq_left hj,← Rat.cast_sub,uniformTimes_step]
  simp

theorem hatTime_cut (hN : 0 < N) (hj : j ≤ N) :
    hatTime N (j-1) ≤ hatTime N j ∧ hatTime N j ≤ hatTime N (j+1) ∧
    hatTime N (j-1) < hatTime N (j+1) := by
  have hm := hatTime_mono hN (Nat.sub_le j 1)
  have he := hatTime_mono hN (Nat.le_succ j)
  refine ⟨hm,he,?_⟩
  rcases Nat.eq_zero_or_pos j with h|h
  · subst j
    exact hatTime_strict hN
  have hs := hatTime_strict (show j-1 < N by omega)
  rw [Nat.sub_add_cancel h] at hs
  exact hs.trans_le he

theorem hatTime_scaled (hN : 0 < N) (hj : j ≤ N) :
    (N:ℝ) * (hatTime N j : ℝ) = j := by
  rw [hatTime,min_eq_left hj,uniformTimes]
  simp
  field_simp

end FPP3
