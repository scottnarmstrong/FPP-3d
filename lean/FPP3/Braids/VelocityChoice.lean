module

public import FPP3.Braids.MotionInflation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common logarithmic velocity allowance independent of the mesh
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


noncomputable def meshVelocity (ν : ProbabilityMeasure RationalField) (ρ β : ℝ) (n : ℕ) :=
  meshSteepness β (dyadicSize n) * motionSpeed ν ρ n

theorem motion_budget_positive (hρ : 0 < ρ) (hC : 0 ≤ C) (m n : ℕ) :
    0 ≤ enlargedBudget ρ C (motionConfidence n) m 0 := by
  rw [enlargedBudget_eq,pow_zero,mul_one]
  have hi := interpolationFactor_nonneg hρ hC
  have hh := motionConfidence_nonneg n
  positivity

theorem velocity_choice (hg : GaugeRatioControl ν ρ 1 K) (hK : 1 ≤ K) (hC : 0 ≤ C)
    (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hα : 0 ≤ α) :
    ∃ β : ℝ, 0 ≤ β ∧ ∀ᶠ n : ℕ in atTop,
      meshSteepness α (dyadicSize n) ≤ meshVelocity ν ρ β n ∧
      ∀ X, MotionObservations ν ρ C (motionConfidence n) n X →
        MotionBudget X n ((2:ℝ)^(4*n)) (meshVelocity ν ρ β n) := by
  have hk := zero_le_one.trans hK
  obtain ⟨β,hβ,hh⟩ :=
    dyadic_power_bound (powerBound_motionInflation hk hC hρ hα)
  refine ⟨β,hβ,?_⟩
  filter_upwards [hh,(powerBound_const hk).dyadic_le] with n hn hn'
  rw [motionInflation_eq] at hn
  have h₁ := meshSteepness_one hα (dyadicSize_pos n) (dyadicSize_le n)
  have h₂ := meshSteepness_one hβ (dyadicSize_pos n) (dyadicSize_le n)
  have h₃ := motion_budget_positive hρ hC (6*n) n
  have hs := motionSpeed_floor hg hK hν hr n
  have hv := motionSpeed_pos hν hr n
  constructor
  · have hl := (le_add_of_nonneg_right
      (by positivity : 0 ≤ 2*K*enlargedBudget ρ C (motionConfidence n) (6*n) 0)).trans hn
    rw [meshVelocity]
    linarith only [mul_le_mul_of_nonneg_left hs (zero_le_one.trans h₁),
      mul_le_mul_of_nonneg_right hl hv.le]
  intro X hx
  refine hx.budget hν hr hg hK (m:=6*n) ?_ ?_
  · refine (mul_le_mul_of_nonneg_right hn' (by positivity : 0 ≤ (2:ℝ)^(4*n))).trans_eq ?_
    rw [dyadicSize,show 6*n = n+4*n+n by omega,pow_add,pow_add]
    field_simp
  have hp := mul_nonneg hk (zero_le_one.trans h₁)
  linarith only [hn,hp,mul_le_mul_of_nonneg_right h₂ (zero_le_one.trans h₂)]

end FPP3
