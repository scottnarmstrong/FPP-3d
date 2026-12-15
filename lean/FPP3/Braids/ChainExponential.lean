module

public import FPP3.Braids.ResidueEntropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential gain per chain before choosing the separation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


theorem long_chain_exponential (hP : 0 < P) (hα : 0 < α) (hξ : 0 ≤ ξ)
    (hξ' : ξ ≤ Real.exp (-4/α)) (hn : 2*(P:ℝ) ≤ α*n)
    (hm : α*(n:ℝ) ≤ (P:ℝ)*m) :
    ξ^(m-1) ≤ Real.exp (-2*(n:ℝ)/P) := by
  have hp : (0:ℝ) < P := by exact_mod_cast hP
  have hm' : 1 ≤ m := by
    by_contra! h
    rw [show m = 0 by omega,Nat.cast_zero,mul_zero] at hm
    linarith only [hm,hn,hp]
  refine (pow_le_pow_left₀ hξ hξ' _).trans ?_
  rw [← Real.exp_nat_mul,Real.exp_le_exp,Nat.cast_sub hm',Nat.cast_one]
  field_simp
  linarith only [hn,hm]

theorem residue_entropy_exp (hP : 0 < P) (n : ℕ) :
    (2:ℝ)^(n/P+1) * Real.exp (-2*(n:ℝ)/P) ≤ Real.exp (1-(n:ℝ)/P) := by
  have hp : (0:ℝ) < P := by exact_mod_cast hP
  have hl : Real.log 2 ≤ 1 := by
    linarith only [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]
  have he : ((n/P:ℕ):ℝ) ≤ (n:ℝ)/P := by
    rw [le_div_iff₀ hp]
    exact_mod_cast Nat.div_mul_le_self n P
  have h := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg (n/P+1) (α:=ℝ))
  rw [Nat.cast_add,Nat.cast_one,mul_one] at h
  conv_lhs =>
    lhs
    lhs
    rw [← Real.exp_log (by norm_num : (0:ℝ) < 2)]
  rw [← Real.exp_nat_mul,← Real.exp_add,Real.exp_le_exp,Nat.cast_add,Nat.cast_one]
  exact (add_le_add (h.trans (add_le_add he le_rfl)) le_rfl).trans_eq (by ring)

end FPP3
