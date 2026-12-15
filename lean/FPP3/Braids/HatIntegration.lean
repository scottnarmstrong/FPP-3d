module

public import FPP3.Braids.BudgetIntegrability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# L² controls for every slope on a fixed mesh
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}


theorem hatFlux_abs (hN : 0 < N) (he : ‖e₀‖ = 1) (hw : TracksIn 0 1 B w) (j : ℕ) :
    |hatFlux N j e₀ w| ≤ (N:ℝ)*(2*B) := by
  rw [hatFlux,abs_mul,abs_of_nonneg (Nat.cast_nonneg N)]
  refine mul_le_mul_of_nonneg_left ((abs_real_inner_le_norm _ _).trans ?_) (Nat.cast_nonneg _)
  rw [he,mul_one,two_mul]
  exact (norm_sub_le _ _).trans (add_le_add (hw _ (hatTime_mem hN _)) (hw _ (hatTime_mem hN _)))

theorem hatDot_abs (hN : 0 < N) (he : ‖e₀‖ = 1) (hℓ : 0 ≤ ℓ)
    (hw : TracksIn 0 1 B w) (j : ℕ) (p : BraidSpace) :
    |hatDot N j ℓ p e₀ w| ≤ ℓ + (4*(N:ℝ))*B := by
  rw [hatDot]
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · split
    · refine (abs_real_inner_le_norm _ _).trans ?_
      rw [he,mul_one]
      exact penaltyGradient_norm hℓ _ _
    rwa [abs_zero]
  · exact (abs_sub _ _).trans ((add_le_add (hatFlux_abs hN he hw _)
      (hatFlux_abs hN he hw _)).trans_eq (by ring))

theorem Optimum.hat_memLp (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) :
    MemLp (fun X => hatDot N j ℓ p e₀ (P₀ X)) 2 (ν : Measure RationalField) := by
  have hc := freeControl_memLp hν (norm_nonneg p)
  refine ((memLp_const ℓ).add (hc.const_mul (4*(N:ℝ)))).mono
    ((hatDot_continuous N j ℓ p e₀).measurable.comp hw.1).aestronglyMeasurable ?_
  filter_upwards [hν.1.1,hν.unit_budget,hw.2] with X hX hu hx
  have hs := (hx.control hX hu (one_le_unitBudget X) hℓ (le_refl ‖p‖) zero_le_one).2.1
  rw [Real.norm_eq_abs,Real.norm_eq_abs]
  exact (hatDot_abs hN he (zero_le_one.trans hℓ) hs j p).trans (le_abs_self _)

end FPP3
