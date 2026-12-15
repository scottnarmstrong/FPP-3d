module

public import FPP3.Braids.GatedIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the cancellation errors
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
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem slope_summation (u v : ℕ → ℝ)
    (hu : ε < ∑ j ∈ Finset.range (N+1), u j)
    (h₀ : |u 0| ≤ T) (hv : ∀ j ≤ N, 0 < j → |v j| ≤ C) :
    2*ε - (2*T + (N:ℝ)*C) <
        ∑ j ∈ Finset.range N, (2*u (j+1) - v (j+1)) := by
  have hb : ∑ j ∈ Finset.range N, v (j+1) ≤ (N:ℝ)*C := by
    refine (Finset.sum_le_sum (s := Finset.range N) (g := fun _ => C) ?_).trans_eq ?_
    · intro j hj
      exact le_trans (le_abs_self _) (hv _ (Finset.mem_range.mp hj) (Nat.succ_pos j))
    · simp
  rw [Finset.sum_range_succ'] at hu
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
  linarith [(abs_le.mp h₀).2]

theorem mesh_sum_error (C T : ℝ) (hε : 0 < ε) :
    ∀ᶠ n in atTop, 2*(T*(dyadicSize n)^4) +
      (2:ℝ)^n * (C * (dyadicSize n)^4 * (2*((2:ℝ)^n*(2:ℝ)^n))) < ε := by
  have h : Tendsto (fun n => 2*(T*(dyadicSize n)^4) + 2*C*dyadicSize n) atTop (𝓝 0) := by
    simpa using (((dyadicSize_tendsto.pow 4).const_mul T).const_mul 2).add
      (dyadicSize_tendsto.const_mul (2*C))
  filter_upwards [h.eventually (gt_mem_nhds hε)] with n hn
  refine lt_of_eq_of_lt ?_ hn
  unfold dyadicSize
  field_simp

end FPP3
