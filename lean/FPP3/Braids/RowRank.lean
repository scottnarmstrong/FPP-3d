module

public import FPP3.Braids.RowResampling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The dyadic radius needed for a near-minimizing row
-/

public section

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
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}

theorem small_log_rank (hH : 1 ≤ H) :
    ∃ m : ℕ, H ≤ (2:ℝ)^m ∧ (m:ℝ) ≤ 2*log H + 1 := by
  let m := ⌈2*log H⌉₊
  have he := log_nonneg hH
  have hm : 2*log H ≤ (m:ℝ) := Nat.le_ceil _
  have hh : 1/2 ≤ log 2 := by
    have hu := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2⁻¹)
    rw [Real.log_inv] at hu
    linarith
  refine ⟨m,?_,(Nat.ceil_lt_add_one (by positivity : 0 ≤ 2*log H)).le⟩
  apply (Real.log_le_log_iff (zero_lt_one.trans_le hH) (by positivity)).mp
  rw [Real.log_pow]
  linarith only [hm,mul_le_mul_of_nonneg_left hh (Nat.cast_nonneg (α := ℝ) m)]

theorem rowLoss_bound (hK : 0 ≤ K) (N : ℕ) :
    N*K + 1 + rowLoss N K ≤ ((N:ℝ)+1)*(2*N*K+1)^2 := by
  have he : 1 ≤ 2*N*K+1 := le_add_of_nonneg_left (by positivity)
  have hh := le_self_pow₀ he (by decide : (2:ℕ) ≠ 0)
  unfold rowLoss
  linarith only [hh,mul_nonneg (Nat.cast_nonneg (α := ℝ) N) (sq_nonneg (2*N*K+1))]

theorem row_rank (hK : 0 ≤ K) (hN : 0 < N) :
    ∃ m : ℕ, N*K + 1 + rowLoss N K ≤ (2:ℝ)^m ∧
      (m:ℝ) ≤ 6*log N + 8*K + 3 := by
  have hn : (1:ℝ) ≤ N := by exact_mod_cast hN
  have hn' := zero_lt_one.trans_le hn
  have he : 1 ≤ 2*N*K+1 := le_add_of_nonneg_left (by positivity)
  have hh := one_le_mul_of_one_le_of_one_le (by simp : (1:ℝ) ≤ N+1) (one_le_pow₀ he (n := 2))
  obtain ⟨m,hm,hu⟩ := small_log_rank hh
  refine ⟨m,(rowLoss_bound hK N).trans hm,hu.trans ?_⟩
  rw [Real.log_mul (by positivity) (by positivity),Real.log_pow]
  push_cast
  have h₁ : log (N+1:ℝ) ≤ log N + 1 := by
    have hj := Real.log_le_log (by positivity : 0 < (N:ℝ)+1)
      (by linarith : (N:ℝ)+1 ≤ N*2)
    rw [Real.log_mul hn'.ne' (by norm_num)] at hj
    linarith only [hj,Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]
  have h₂ : log (2*N*K+1) ≤ log N + 2*K := by
    have hj := Real.log_le_log (by positivity : 0 < 2*N*K+1)
      (by linarith : 2*N*K+1 ≤ N*(2*K+1))
    rw [Real.log_mul hn'.ne' (by positivity)] at hj
    linarith only [hj,Real.log_le_sub_one_of_pos (by positivity : 0 < 2*K+1)]
  linarith only [h₁,h₂]

end FPP3
