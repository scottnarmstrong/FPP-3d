module

public import FPP3.Braids.MeshCancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mesh allowances shrink and contain the natural width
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


theorem meshPrice_upper (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hγ : 0 ≤ γ) (hs : s < 1/3) :
    ∀ᶠ n in atTop, meshPrice ν ρ γ n ≤ (dyadicSize n)^s := by
  obtain ⟨C,hC,hh⟩ := gaugeEnvelope_upper hν hr
  have hc := (powerBound_const hC.le).mul (powerBound_id.rpow hγ)
  filter_upwards [dyadicSize_small.eventually (hc.mesh_small (sub_pos.mpr hs) zero_lt_one)]
    with n hn
  have hu := dyadicSize_pos n
  have hl := zero_le_one.trans (meshSteepness_one hγ hu (dyadicSize_le n))
  refine (mul_le_mul_of_nonneg_right (hh _ hu (dyadicSize_le n)) hl).trans ?_
  have h₁ := mul_le_mul_of_nonneg_right hn (Real.rpow_nonneg hu.le s)
  rw [mul_assoc,← Real.rpow_add hu,sub_add_cancel,one_mul] at h₁
  rw [mul_right_comm]
  exact h₁

theorem meshPrice_small (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hγ : 0 ≤ γ) (hδ : 0 < δ) :
    ∀ᶠ n in atTop, meshPrice ν ρ γ n ≤ δ := by
  have hh := dyadicSize_small.eventually
    ((powerBound_const zero_le_one).mesh_small (by norm_num : (0:ℝ) < 1/4) hδ)
  filter_upwards [meshPrice_upper hν hr hγ (by norm_num : (1:ℝ)/4 < 1/3),hh] with n hn ht
  exact hn.trans (by simpa only [one_mul] using ht)

theorem meshEntrance_small (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hγ : 0 ≤ γ) (hδ : 0 < δ) :
    ∀ᶠ n in atTop, meshEntrance ν ρ γ n ≤ δ := by
  filter_upwards [meshPrice_small hν hr (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) hγ)
    (pow_pos hδ 2)] with n hn
  refine le_of_sq_le_sq ?_ hδ.le
  rw [meshEntrance_sq hν hr]
  exact (mul_le_of_le_one_left (meshPrice_pos hν hr _ _).le (dyadicSize_le n)).trans hn

theorem meshEntrance_lower (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hγ : 0 ≤ γ) (n : ℕ) :
    motionWidth ν ρ n ≤ meshEntrance ν ρ γ n :=
  le_mul_of_one_le_right (motionWidth_pos hν hr n).le
    (meshSteepness_one hγ (dyadicSize_pos n) (dyadicSize_le n))

end FPP3
