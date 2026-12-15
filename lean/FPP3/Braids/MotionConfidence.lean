module

public import FPP3.Braids.ObservedMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summable confidence losses across all dyadic scales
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


noncomputable def motionConfidence (n : ℕ) :=
  (meshLog (dyadicSize n))^2 + Real.log (((2:ℝ)^n)^2)

theorem motionConfidence_nonneg (n : ℕ) : 0 ≤ motionConfidence n :=
  add_nonneg (sq_nonneg _) (Real.log_nonneg (one_le_pow₀ (one_le_pow₀ (by norm_num))))

theorem motionConfidence_bound (n : ℕ) :
    ((n:ℝ)+1) * (((2:ℝ)^(n+1)+1) * (5000*exp (-motionConfidence n))) ≤
      15000 * exp (-(meshLog (dyadicSize n))^2) := by
  have hn : (n:ℝ)+1 ≤ (2:ℝ)^n := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [Nat.cast_succ,pow_succ]
      linarith only [ih,(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  have hm : (2:ℝ)^(n+1)+1 ≤ 3*(2:ℝ)^n := by
    rw [pow_succ]
    linarith only [one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n:=n)]
  refine (mul_le_mul hn (mul_le_mul_of_nonneg_right hm (by positivity))
    (by positivity) (by positivity)).trans_eq ?_
  rw [motionConfidence,neg_add,Real.exp_add,Real.exp_neg (Real.log _),
    Real.exp_log (by positivity : 0 < ((2:ℝ)^n)^2)]
  field_simp
  ring

theorem dyadic_meshLog (n : ℕ) : meshLog (dyadicSize n) = 1+(n:ℝ)*Real.log 2 := by
  rw [meshLog,dyadicSize,one_div,inv_inv,Real.log_pow]

theorem motionConfidence_eq (n : ℕ) :
    motionConfidence n = (1+(n:ℝ)*Real.log 2)^2 + 2*((n:ℝ)*Real.log 2) := by
  rw [motionConfidence,dyadic_meshLog,Real.log_pow,Real.log_pow]
  norm_num

end FPP3
