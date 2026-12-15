module

public import FPP3.Braids.FreeDiameter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform power-law diameter in the original mesh parameter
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


noncomputable def meshLog (h : ℝ) : ℝ := 1 + Real.log (1/h)

theorem one_le_meshLog (hh : 0 < H) (hu : H ≤ 1) : 1 ≤ meshLog H :=
  le_add_of_nonneg_right (Real.log_nonneg ((le_div_iff₀ hh).mpr (by simpa)))

theorem meshLog_hundredth (h : ℝ) : meshLog h = 1+100*(-Real.log h/100) := by
  rw [meshLog,one_div,Real.log_inv]
  ring

theorem free_diameter (hν : InterpolatedLimit ν) (hα : 0 ≤ α) (hR : 0 ≤ R)
    (hC : 0 < C) (hδ : 0 < δ) :
    ∀ᶠ h : ℝ in 𝓝[>] 0, ∀ ℓ : ℝ, 1 ≤ ℓ → ℓ ≤ meshLog h ^ α →
      ∀ p : BraidSpace, ‖p‖ ≤ R →
        (ν : Measure RationalField).real
          (freeSpread ℓ p (C*h^((3:ℝ)/20)) (δ*h^((1:ℝ)/100))) ≤ h^((1:ℝ)/20) := by
  have hc := (powerBound_const (by norm_num : (0:ℝ) ≤ 100)).mul powerBound_id
  have hf := ((powerBound_const zero_le_one).add hc).rpow hα
  have he := logHundredth_tendsto.eventually (free_diameter_exp hν hf hR hC hδ)
  filter_upwards [he,self_mem_nhdsWithin] with h hh h'
  have hp : 0 < h := h'
  rw [meshLog_hundredth,show (3:ℝ)/20 = 15/100 by norm_num,
    show (1:ℝ)/20 = 5/100 by norm_num,logHundredth_rpow hp,
    logHundredth_rpow hp,logHundredth_rpow hp]
  exact hh

end FPP3
