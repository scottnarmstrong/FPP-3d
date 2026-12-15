module

public import FPP3.Braids.MeshRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a common logarithmic entrance width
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


noncomputable def meshEntrance (ν : ProbabilityMeasure RationalField) (ρ γ : ℝ) (n : ℕ) :=
  motionWidth ν ρ n * meshSteepness γ (dyadicSize n)

noncomputable def meshPrice (ν : ProbabilityMeasure RationalField) (ρ γ : ℝ) (n : ℕ) :=
  motionGauge ν ρ n * meshSteepness γ (dyadicSize n)

theorem dyadicSize_four (hn : 2 ≤ n) : dyadicSize (n-2) = 4*dyadicSize n := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_comm 2 k,Nat.add_sub_cancel,dyadicSize_half (k+1),dyadicSize_half]
  ring

theorem dyadicSize_velocity (ν : ProbabilityMeasure RationalField) (ρ β : ℝ) (n : ℕ) :
    dyadicSize n * meshVelocity ν ρ β n = motionWidth ν ρ n * meshSteepness β (dyadicSize n) := by
  have hh := dyadicSize_pos n
  rw [meshVelocity,motionSpeed]
  field_simp

theorem entrance_allowance (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hβ : 0 ≤ β) :
    ∃ γ : ℝ, 0 ≤ γ ∧ ∀ᶠ n : ℕ in atTop,
      arcMotion (n-2) (meshVelocity ν ρ β n) ≤ meshEntrance ν ρ γ n / 8 := by
  have hh := ((powerBound_const (by norm_num : (0:ℝ) ≤ 128)).mul
    (powerBound_id.add powerBound_one)).mul (powerBound_dyadicLog.rpow hβ)
  obtain ⟨γ,hγ,he⟩ := dyadic_power_bound hh
  refine ⟨γ,hγ,?_⟩
  filter_upwards [he,eventually_ge_atTop (2:ℕ)] with n hn hn'
  rw [← dyadic_meshLog] at hn
  have he' : (128:ℝ)*(((n-2:ℕ):ℝ)+1) * meshSteepness β (dyadicSize n) ≤
      meshSteepness γ (dyadicSize n) := by
    refine le_trans ?_ hn
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (add_le_add (by exact_mod_cast Nat.sub_le n 2) le_rfl)
        (by norm_num)) (zero_le_one.trans (meshSteepness_one hβ (dyadicSize_pos n) (dyadicSize_le n)))
  rw [arcMotion,dyadicSize_four hn',meshEntrance]
  have hw := (motionWidth_pos hν hr n).le
  have hz := mul_le_mul_of_nonneg_left he' hw
  have hx := dyadicSize_velocity ν ρ β n
  rw [show 4*(((n-2:ℕ):ℝ)+1)*(4*dyadicSize n) * meshVelocity ν ρ β n =
    16*(((n-2:ℕ):ℝ)+1)*(dyadicSize n * meshVelocity ν ρ β n) by ring,hx]
  linarith only [hz]

end FPP3
