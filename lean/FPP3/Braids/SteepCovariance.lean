module

public import FPP3.Braids.SteepMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The covariance gap persists for large smooth prices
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


noncomputable def freeCovariance (ν : ProbabilityMeasure RationalField) (ℓ : ℝ)
    (p : BraidSpace) := covariance (fun X => freeMinimum X ℓ 0)
      (fun X => freeMinimum X ℓ p) (ν : Measure RationalField)

theorem steep_covariance (hν : InterpolatedLimit ν) (p : BraidSpace) :
    Tendsto (fun ℓ => freeCovariance ν ℓ p) atTop (𝓝 (flatCovariance ν p)) := by
  obtain ⟨_,_,hn,ht,_,_,hp,_⟩ := hν.1
  rw [flatCovariance,covariance_eq_sub (unitFlat_memLp hn ht hp 0) (unitFlat_memLp hn ht hp p)]
  refine ((steep_product hν 0 p).sub ((steep_mean hν 0).mul (steep_mean hν p))).congr' ?_
  filter_upwards [eventually_ge_atTop (1:ℝ)] with ℓ hℓ
  exact (covariance_eq_sub (freeMinimum_memLp hν hℓ 0) (freeMinimum_memLp hν hℓ p)).symm

theorem steep_covariance_drop (hν : InterpolatedLimit ν) (he : ‖e₀‖ = 1) :
    ∃ s t ε : ℝ, 0 < s ∧ s < t ∧ 0 < ε ∧ ∀ᶠ ℓ : ℝ in atTop,
      ε*(t-s) < freeCovariance ν ℓ (s • e₀) - freeCovariance ν ℓ (t • e₀) := by
  obtain ⟨s,t,hs,hst,h⟩ := critical_covariance_drop hν.1 e₀ he
  have hp := sub_pos.mpr h
  have hh := sub_pos.mpr hst
  refine ⟨s,t,_,hs,hst,div_pos (half_pos hp) hh,?_⟩
  rw [div_mul_cancel₀ _ hh.ne']
  exact ((steep_covariance hν (s • e₀)).sub (steep_covariance hν (t • e₀))).eventually
    (lt_mem_nhds (half_lt_self hp))

end FPP3
