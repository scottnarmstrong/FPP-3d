module

public import FPP3.Braids.SpreadSuppression
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantitative diameter of all near-optimal trajectories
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


theorem free_diameter_exp (hν : InterpolatedLimit ν) (hf : PowerBound f) (hR : 0 ≤ R)
    (hC : 0 < C) (hδ : 0 < δ) :
    ∀ᶠ t : ℝ in atTop, ∀ ℓ : ℝ, 1 ≤ ℓ → ℓ ≤ f t → ∀ p : BraidSpace, ‖p‖ ≤ R →
      (ν : Measure RationalField).real
        (freeSpread ℓ p (C*exp (-15*t)) (δ*exp (-1*t))) ≤ exp (-5*t) := by
  obtain ⟨K,hK,hh⟩ := hν.unit_envelope_tail
  have hk := powerBound_const (zero_le_one.trans hK)
  have ht := (powerBound_const (by norm_num : (0:ℝ) ≤ 10)).mul powerBound_id
  have hg := (hk.mul ((powerBound_const zero_le_one).add ht)).free (powerBound_const hR)
  filter_upwards [expMesh_tolerance hC,expMesh_probability hf hg hC,
    expMesh_error hg hR hδ,eventually_ge_atTop (0:ℝ)] with t h₁ h₂ h₃ ht'
  intro ℓ hℓ hm p hp
  have hu : 0 ≤ 10*t := by positivity
  have hb := one_le_mul_of_one_le_of_one_le hK (le_add_of_nonneg_right hu)
  exact (freeSpread_bound hν hb hℓ hp (mul_pos hC (exp_pos _)) h₁.1 (expMesh_pos t)
    rfl (exp_pos _) h₁.2 h₃).trans ((add_le_add (hh _ hu) le_rfl).trans (h₂ ℓ hℓ hm))

theorem logHundredth_rpow (hh : 0 < H) (t : ℝ) :
    H ^ (t/100) = exp (-t*(-Real.log H/100)) := by
  rw [Real.rpow_def_of_pos hh]
  congr 1
  ring

theorem logHundredth_tendsto :
    Tendsto (fun h : ℝ => -Real.log h/100) (𝓝[>] 0) atTop := by
  simpa only [div_eq_mul_inv,neg_mul,mul_neg] using
    (Real.tendsto_log_nhdsGT_zero.atBot_mul_const_of_neg
      (show -(100:ℝ)⁻¹ < 0 by norm_num))

end FPP3
