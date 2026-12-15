module

public import FPP3.Braids.MeshSiteCount
public import FPP3.Braids.MeshCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A union bound over all mesh sites at one resolution
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {Q : Bool → ℕ → ℕ → RationalField → ℝ}
variable {κ : ℕ → Kernel RationalField RationalField}


theorem mesh_exponential (n : ℕ) (u : ℝ) :
    exp (-(u * log 2)*(n:ℝ)) = (dyadicSize n)^u := by
  have he : exp (-(u * log 2)*(n:ℝ)) = exp (-((n:ℝ) * log 2))^u := by
    rw [← Real.exp_mul]
    congr 1
    ring
  rw [he,exp_neg,exp_nat_mul,exp_log (by norm_num : (0:ℝ) < 2)]
  rfl

theorem site_exponential_budget (hn : 1 ≤ n) (M : ℝ) :
    ((2:ℝ)^n)^6 * (2*exp (-((M+7)*log 2)*(n:ℝ))) ≤ (dyadicSize n)^M := by
  have hp := dyadicSize_pos n
  have he : (2:ℝ) ≤ 2^n := (pow_one _).symm.le.trans (pow_le_pow_right₀ (by norm_num) hn)
  rw [mesh_exponential,Real.rpow_add hp,Real.rpow_ofNat]
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right he
    (by positivity)) (by positivity)).trans_eq ?_
  unfold dyadicSize
  field_simp

theorem mesh_site_union (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (M : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ A : MeshSite ν ρ n → Set RationalField,
      (∀ o, (ν : Measure RationalField).real (A o) ≤ 2*exp (-((M+7)*log 2)*(n:ℝ))) →
      (ν : Measure RationalField).real (⋃ o, A o) ≤ (dyadicSize n)^M := by
  filter_upwards [meshSite_card hν hρ hr,eventually_ge_atTop 1] with n hc hn
  intro A hA
  exact (finite_failure_union Subset.rfl hA).trans
    ((mul_le_mul_of_nonneg_right hc (by positivity)).trans (site_exponential_budget hn M))

end FPP3
