module

public import FPP3.Braids.MotionWidthAllowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Paying for endpoint displacement on the profile scale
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem allowance_times_step (hv : 0 ≤ v) (hd : arcMotion k v ≤ D/8) :
    profileAllowance k v (3*D) * dyadicSize k ≤ 64*D^2 := by
  have hs := dyadicSize_pos k
  have ha := arcMotion_nonneg k hv
  have hD : 0 ≤ D := by linarith only [ha,hd]
  have he : dyadicSize k*v ≤ D := by
    have hh := mul_nonneg (Nat.cast_nonneg k : 0 ≤ (k:ℝ)) (mul_nonneg hs.le hv)
    unfold arcMotion at hd
    linarith only [hh,hd,hD,mul_nonneg hs.le hv]
  have hu : 3*D+arcMotion k v ≤ 4*D := by linarith only [hd,hD]
  have h₁ := pow_le_pow_left₀ (mul_nonneg hs.le hv) he 2
  have h₂ := pow_le_pow_left₀ (by positivity) hu 2
  have h₃ := mul_le_mul he hu (by positivity) hD
  rw [profileAllowance,add_mul,add_mul,div_mul_cancel₀ _ hs.ne']
  linarith only [h₁,h₂,h₃,sq_nonneg D]

theorem meshEntrance_sq (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (n : ℕ) (γ : ℝ) :
    meshEntrance ν ρ γ n ^ 2 = dyadicSize n * meshPrice ν ρ (2*γ) n := by
  have ht := zero_le_one.trans (one_le_meshLog (dyadicSize_pos n) (dyadicSize_le n))
  rw [meshEntrance,mul_pow,motionWidth_sq hν hr,meshPrice,meshSteepness,meshSteepness,
    mul_comm (2:ℝ) γ,Real.rpow_mul ht,Real.rpow_two,mul_assoc]

theorem price_allowance (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hγ : 0 ≤ γ)
    (hn : 2 ≤ n) (hl : 1600 ≤ meshLog (dyadicSize n)) (hv : 0 ≤ v)
    (hd : arcMotion (n-2) v ≤ meshEntrance ν ρ γ n/8) :
    profileAllowance (n-2) v (3*meshEntrance ν ρ γ n) ≤ meshPrice ν ρ (2*γ+1) n/100 := by
  have hh := allowance_times_step hv hd
  rw [dyadicSize_four hn,meshEntrance_sq hν hr] at hh
  have hs := dyadicSize_pos n
  have hp := meshSteepness_one (by positivity : 0 ≤ 2*γ) hs (dyadicSize_le n)
  have he : 0 ≤ dyadicSize n * meshPrice ν ρ (2*γ) n :=
    mul_nonneg hs.le (mul_nonneg (motionGauge_pos hν hr _).le (zero_le_one.trans hp))
  have hc : meshPrice ν ρ (2*γ+1) n =
      meshPrice ν ρ (2*γ) n * meshLog (dyadicSize n) := by
    rw [meshPrice,meshPrice,meshSteepness,meshSteepness,
      Real.rpow_add_one (by linarith only [hl] : meshLog (dyadicSize n) ≠ 0),mul_assoc]
  rw [hc]
  exact le_of_mul_le_mul_left (by linarith only [hh,mul_le_mul_of_nonneg_left hl he]) hs

end FPP3
