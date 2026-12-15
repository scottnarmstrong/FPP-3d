module

public import FPP3.Braids.LinearActivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting increases inside a prescribed range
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
variable {η : ℝ} {i₀ : RationalStep}
variable {A : ℕ → Prop} {F : ℕ → ℝ} {a₀ b₀ p₀ q₀ : ℝ}

def ManyAnnuli (A : ℕ → Prop) (a b : ℝ) (n : ℕ) (c : ℝ) : Prop :=
  ∃ J : Finset ℕ, c*n ≤ (J.card:ℝ) ∧
    ∀ j ∈ J, A j ∧ a*n ≤ (j:ℝ) ∧ (j:ℝ)+1 ≤ b*n

theorem LinearActivity.count (h : LinearActivity A F s C D) (hmn : m ≤ n) :
    ∃ J : Finset ℕ, F n-F m ≤ (J.card:ℝ)*C ∧ ∀ j ∈ J, A j ∧ j ∈ Finset.Ico m n := by
  classical
  let J := (Finset.Ico m n).filter A
  refine ⟨J,?_,fun _ hj => (Finset.mem_filter.mp hj).symm⟩
  have he (j : ℕ) : F (j+1)-F j ≤ if A j then C else (0:ℝ) := by
    split
    · exact h.2.1 _
    next hj => exact sub_nonpos.mpr (le_of_not_gt fun hf => hj (h.2.2 _ hf))
  have hh := Finset.sum_le_sum (s := Finset.Ico m n) (fun j _ => he j)
  rw [Finset.sum_Ico_eq_sub _ hmn,Finset.sum_range_sub,Finset.sum_range_sub,
    ← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul] at hh
  exact (sub_sub_sub_cancel_right _ _ _).symm.trans_le hh

theorem LinearActivity.many (h : LinearActivity A F s C D) (hC : 0 < C)
    (hmn : m ≤ n) (ha : a₀*N ≤ (m:ℝ)) (hb : (n:ℝ) ≤ b₀*N)
    (hg : K*N ≤ F n-F m) :
    ManyAnnuli A a₀ b₀ N (K/C) := by
  obtain ⟨J,hJ,hj⟩ := h.count hmn
  refine ⟨J,?_,?_⟩
  · rw [div_mul_eq_mul_div,div_le_iff₀ hC]
    exact hg.trans hJ
  intro j hj'
  obtain ⟨he,hj''⟩ := hj _ hj'
  obtain ⟨hl,hu⟩ := Finset.mem_Ico.mp hj''
  exact ⟨he,ha.trans (by exact_mod_cast hl),
    le_trans (by exact_mod_cast (show j+1 ≤ n from hu)) hb⟩

theorem eventually_nat_linear (hs : 0 < s) (B : ℝ) :
    ∀ᶠ n : ℕ in atTop, B ≤ s*n := by
  filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop (B/s))]
    with n hn
  exact (div_le_iff₀' hs).mp hn

theorem ceil_floor_gap (ha : 0 ≤ a₀)
    (h : 2 ≤ (b₀-a₀)*N) :
    ⌈a₀*N⌉₊ ≤ ⌊b₀*N⌋₊ := by
  have hl := Nat.ceil_lt_add_one (by positivity : 0 ≤ a₀*N)
  have hu := Nat.lt_floor_add_one (b₀*N)
  exact_mod_cast (show (⌈a₀*N⌉₊:ℝ) ≤ (⌊b₀*N⌋₊:ℝ) by linarith only [h,hl,hu])

end FPP3
