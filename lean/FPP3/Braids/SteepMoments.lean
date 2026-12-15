module

public import FPP3.Braids.SteepLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convergence of joint moments in the hard-constraint limit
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


noncomputable def freeMajorant (p : BraidSpace) (X : RationalField) : ℝ :=
  unitBudget X + ‖p‖ + 2

theorem freeMajorant_memLp (hν : InterpolatedLimit ν) (p : BraidSpace) :
    MemLp (freeMajorant p) 2 (ν : Measure RationalField) :=
  (hν.unitBudget_memLp.add (memLp_const ‖p‖)).add (memLp_const 2)

theorem freeMinimum_majorant (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (p : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField), ‖freeMinimum X ℓ p‖ ≤ freeMajorant p X := by
  filter_upwards [hν.unit_budget] with X hX
  rw [Real.norm_eq_abs]
  exact freeMinimum_abs hX hℓ (le_refl ‖p‖)

theorem steep_mean (hν : InterpolatedLimit ν) (p : BraidSpace) :
    Tendsto (fun ℓ => ∫ X, freeMinimum X ℓ p ∂(ν : Measure RationalField)) atTop
      (𝓝 (∫ X, unitFlat p X ∂(ν : Measure RationalField))) := by
  refine tendsto_integral_filter_of_dominated_convergence (freeMajorant p)
    (Eventually.of_forall fun ℓ => (freeMinimum_measurable ℓ p).aestronglyMeasurable)
    ((eventually_ge_atTop (1:ℝ)).mono fun _ hℓ => freeMinimum_majorant hν hℓ p)
    ((freeMajorant_memLp hν p).integrable (by norm_num)) ?_
  exact hν.steep.mono fun _ h => h p

theorem steep_product (hν : InterpolatedLimit ν) (p q : BraidSpace) :
    Tendsto (fun ℓ => ∫ X, freeMinimum X ℓ p * freeMinimum X ℓ q ∂(ν : Measure RationalField))
      atTop (𝓝 (∫ X, unitFlat p X * unitFlat q X ∂(ν : Measure RationalField))) := by
  refine tendsto_integral_filter_of_dominated_convergence
    (fun X => freeMajorant p X * freeMajorant q X)
    (Eventually.of_forall fun ℓ => ((freeMinimum_measurable ℓ p).mul
      (freeMinimum_measurable ℓ q)).aestronglyMeasurable) ?_
    ((freeMajorant_memLp hν p).integrable_mul (freeMajorant_memLp hν q)) ?_
  · filter_upwards [eventually_ge_atTop (1:ℝ)] with ℓ hℓ
    filter_upwards [freeMinimum_majorant hν hℓ p,freeMinimum_majorant hν hℓ q] with X hp hq
    rw [norm_mul]
    exact mul_le_mul hp hq (norm_nonneg _) ((norm_nonneg _).trans hp)
  exact hν.steep.mono fun _ h => (h p).mul (h q)

end FPP3
