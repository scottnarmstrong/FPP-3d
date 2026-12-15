module

public import FPP3.Braids.HatCovariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Steepness and polynomial losses on small mesh scales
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


noncomputable def meshSteepness (α h : ℝ) : ℝ := meshLog h ^ α

theorem meshLog_tendsto : Tendsto meshLog (𝓝[>] 0) atTop := by
  refine tendsto_atTop.2 fun b => ?_
  filter_upwards [logHundredth_tendsto.eventually (eventually_ge_atTop ((b-1)/100))]
    with h hh
  rw [meshLog_hundredth]
  linarith only [hh]

theorem meshSteepness_tendsto (hα : 0 < α) : Tendsto (meshSteepness α) (𝓝[>] 0) atTop :=
  (tendsto_rpow_atTop hα).comp meshLog_tendsto

theorem meshSteepness_one (hα : 0 ≤ α) (hh : 0 < H) (hu : H ≤ 1) :
    1 ≤ meshSteepness α H := Real.one_le_rpow (one_le_meshLog hh hu) hα

theorem dyadicSize_small : Tendsto dyadicSize atTop (𝓝[>] 0) :=
  tendsto_nhdsWithin_iff.mpr ⟨dyadicSize_tendsto,Eventually.of_forall fun n => dyadicSize_pos n⟩

theorem meshLog_recover (hh : 0 < H) : H = exp (1 - meshLog H) := by
  rw [meshLog,one_div,Real.log_inv,show 1-(1 + -Real.log H) = Real.log H by ring,
    Real.exp_log hh]

theorem PowerBound.mesh_small (hf : PowerBound f) (hα : 0 < α) (hδ : 0 < δ) :
    ∀ᶠ h : ℝ in 𝓝[>] 0, f (meshLog h)*h^α ≤ δ := by
  have he := meshLog_tendsto.eventually
    ((hf.mul (powerBound_const (Real.exp_pos α).le)).exp_small hα hδ)
  filter_upwards [he,self_mem_nhdsWithin] with h hh hp
  have ht : h^α = exp α * exp (-α*meshLog h) := by
    conv_lhs => rw [meshLog_recover hp]
    rw [← Real.exp_mul,← Real.exp_add]
    congr 1
    ring
  rwa [ht,← mul_assoc]

theorem PowerBound.mesh_sqrt (hf : PowerBound f) (hδ : 0 < δ) :
    ∀ᶠ h : ℝ in 𝓝[>] 0, f (meshLog h)*√h ≤ δ := by
  simp only [Real.sqrt_eq_rpow]
  exact hf.mesh_small (by norm_num) hδ

end FPP3
