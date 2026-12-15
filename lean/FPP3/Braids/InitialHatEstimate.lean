module

public import FPP3.Braids.PricedHatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First-hat cancellation controlled by the initial confinement exception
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


theorem initial_hat_estimate (hν : InterpolatedLimit ν) (hN : 0 < N)
    (hℓ : 1 ≤ meshSteepness α h₀) (ht : 1/(N:ℝ) ≤ h₀)
    (hp : ‖p‖ ≤ R) (hδ : 0 < δ) (hs : 5*δ ≤ ‖p‖)
    (hw : Optimum ν (meshSteepness α h₀) p P₀) (he : ‖e₀‖ = 1) (hT : 0 ≤ T) :
    T * |hatMoment ν N 0 (meshSteepness α h₀) p e₀ P₀| ≤
      9*T^2 * (ν : Measure RationalField).real {X | ¬InitialControl X α h₀ R δ} +
      3 * (∫ X, (initialHatBudget N (meshSteepness α h₀) R (unitBudget X))^2
        ∂(ν : Measure RationalField)) := by
  let ℓ := meshSteepness α h₀
  have hr := (norm_nonneg p).trans hp
  have hz : ‖(0:BraidSpace)‖ ≤ R := by rwa [norm_zero]
  have hs' : 5*δ ≤ dist 0 p := by rwa [dist_zero_left]
  have hh := initial_hat_transfer hν hN hℓ ht hz hp hδ hs' hw e₀
  have hf := freeMinimum_measurable ℓ 0
  have hg := (hatDot_continuous N 0 ℓ p e₀).measurable.comp hw.1
  have hu : Measurable (fun X => initialHatBudget N ℓ R (unitBudget X)) :=
    (initialHatBudget_continuous N ℓ R).measurable.comp unitBudget_measurable
  have hi := (freeMinimum_memLp hν hℓ 0).integrable_mul (hw.hat_memLp hν hℓ he hN 0)
  have hk := (memLp_two_iff_integrable_sq hu.aestronglyMeasurable).mp
    (initialHatBudget_memLp hν N (zero_le_one.trans hℓ) hr)
  have ha := hh.estimate hT (hf.mul hg)
    ((hf.comp measurable_fst).mul (hg.comp measurable_snd)) hu hi
    (hw.mixed_integrable hν hℓ he hN 0 0) hk (hw.moment_abs hν hℓ he hN 0 hz hp)
    (hw.mixed_abs hν hℓ he hN 0 hz hp)
  rw [hatCopies,hw.shared_hat_zero hν hℓ he hN (Nat.zero_le _) 0,sub_zero] at ha
  exact ha

end FPP3
