module

public import FPP3.Braids.DyadicMotionError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mesh velocity and its deterministic lower bound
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


noncomputable def motionSpeed (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (n : ℕ) :=
  motionWidth ν ρ n / dyadicSize n

theorem motionSpeed_pos (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (n : ℕ) :
    0 < motionSpeed ν ρ n :=
  div_pos (motionWidth_pos hν hr n) (dyadicSize_pos n)

theorem motionSpeed_sq (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (n : ℕ) :
    motionSpeed ν ρ n ^ 2 = motionGauge ν ρ n / dyadicSize n := by
  rw [motionSpeed,div_pow,motionWidth_sq hν hr]
  have hs := dyadicSize_pos n
  field_simp

theorem motionSpeed_floor (h : GaugeRatioControl ν ρ 1 K) (hK : 1 ≤ K)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (n : ℕ) :
    1 ≤ K * motionSpeed ν ρ n := by
  have hp := motionSpeed_pos hν hr n
  have hs := dyadicSize_pos n
  have hk := zero_lt_one.trans_le hK
  have hh := h.lower hν hr hK hs (dyadicSize_le n)
  rw [Real.rpow_one,div_le_iff₀ hk] at hh
  have he : 1 ≤ (motionSpeed ν ρ n)^2*K := by
    rw [motionSpeed_sq hν hr,div_mul_eq_mul_div,le_div_iff₀ hs,one_mul]
    exact hh
  have ht := mul_le_mul hK he zero_le_one hk.le
  exact le_of_sq_le_sq (by linarith only [ht]) (by positivity)

theorem motionWidth_floor (h : GaugeRatioControl ν ρ 1 K) (hK : 1 ≤ K)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hk : k ≤ n) :
    dyadicSize n ≤ K * motionWidth ν ρ k := by
  have hh := motionSpeed_floor h hK hν hr k
  rw [motionSpeed,← mul_div_assoc,le_div_iff₀ (dyadicSize_pos _),one_mul] at hh
  exact (dyadicSize_antitone hk).trans hh

end FPP3
