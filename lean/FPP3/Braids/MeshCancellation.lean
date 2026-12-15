module

public import FPP3.Braids.HatWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The conditional-product cancellation estimates on all fine dyadic meshes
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


theorem meshEntrance_pos (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (γ : ℝ) (n : ℕ) :
    0 < meshEntrance ν ρ γ n :=
  mul_pos (motionWidth_pos hν hr n) (Real.rpow_pos_of_pos
    (zero_lt_one.trans_le (one_le_meshLog (dyadicSize_pos n) (dyadicSize_le n))) _)

theorem meshPrice_pos (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (γ : ℝ) (n : ℕ) :
    0 < meshPrice ν ρ γ n :=
  mul_pos (motionGauge_pos hν hr n) (Real.rpow_pos_of_pos
    (zero_lt_one.trans_le (one_le_meshLog (dyadicSize_pos n) (dyadicSize_le n))) _)

theorem dyadicSize_nat_power (n m : ℕ) :
    (dyadicSize n)^(m:ℝ) = 1 / (((2^n:ℕ):ℝ)^m) := by
  rw [Real.rpow_natCast,dyadicSize,inv_pow,one_div,Nat.cast_pow,Nat.cast_ofNat]

theorem ProfilePowers.cancellation (h : ProfilePowers ν ρ α γ)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hα : 0 ≤ α) (m : ℕ) :
    ∀ᶠ n : ℕ in atTop, ∀ j ≤ 2^n, 0 < j → ∀ p q e₀ : BraidSpace,
      ‖p‖ ≤ (2:ℝ)^n → ‖q‖ ≤ (2:ℝ)^n → ‖e₀‖ = 1 → ∀ B : ℝ,
      ∀ᵐ c₀ : ℝ, |∫ X, gatedWinner (2^n) j (meshSteepness α (dyadicSize n))
        p q e₀ c₀ ((2:ℝ)^n) (meshEntrance ν ρ γ n) B X ∂(ν : Measure RationalField)| ≤
        (9+3*gatedMomentBound ν)*(dyadicSize n)^m := by
  filter_upwards [h.departure ((2*m+6:ℕ):ℝ) (by positivity),dyadic_steepness_upper hα]
    with n hn hl
  intro j hj hj' p q e₀ hp hq he B
  have hh := hn j hj
  rw [dyadicSize_nat_power] at hh
  have hu : ((2^n:ℕ):ℝ) = (2:ℝ)^n := by simp
  have hc := gated_cancellation hν.1 (by positivity) hj hj'
    (meshSteepness_one hα (dyadicSize_pos n) (dyadicSize_le n)) he
    (show (0:ℝ) ≤ (2:ℝ)^n by positivity) (hl.trans_eq hu.symm) hu.symm.le
    (hp.trans_eq hu.symm) (hq.trans_eq hu.symm) (meshEntrance_pos hν hr γ n) B m hh
  filter_upwards [hc] with c₀ hc₀
  exact hc₀.trans_eq (by rw [hu,dyadicSize,inv_pow,div_eq_mul_inv])

end FPP3
