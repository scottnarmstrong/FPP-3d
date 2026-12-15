module

public import FPP3.Braids.CountedEvents
public import Mathlib.Probability.Kernel.Condexp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Renewing a field conditionally on a subalgebra
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} {m₀ m₁ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {ι : Type*} {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {A₀ D₀ : Set Ω} {J₂ : ι → Set Ω} {G₀ : Finset ι}
variable [StandardBorelSpace Ω]


noncomputable def renewal (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hm : m₀ ≤ mΩ) : Kernel Ω Ω :=
  (condExpKernel μ m₀).comap id (measurable_id'' hm)

instance renewal_markov (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ) :
    IsMarkovKernel (renewal μ hm) := by
  unfold renewal
  infer_instance

theorem renewal_measurable (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hm : m₀ ≤ mΩ) (hA : MeasurableSet A₀) :
    Measurable[m₀] (fun ω => (renewal μ hm ω).real A₀) :=
  (measurable_condExpKernel (μ:=μ) (m:=m₀) hA).ennreal_toReal

theorem renewal_stationary (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ) :
    (renewal μ hm) ∘ₘ μ = μ := by
  ext A hA
  calc
    _ = ∫⁻ ω, (condExpKernel μ m₀ ω) A ∂μ := Measure.bind_apply hA (renewal μ hm).aemeasurable
    _ = ∫⁻ ω, (condExpKernel μ m₀ ω) A ∂μ.trim hm :=
      (lintegral_trim hm (measurable_condExpKernel hA)).symm
    _ = (condExpKernel μ m₀ ∘ₘ μ.trim hm) A := (Measure.bind_apply hA (condExpKernel μ m₀).aemeasurable).symm
    _ = μ A := by rw [condExpKernel_comp_trim hm]

theorem renewal_integrable (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (hA : MeasurableSet A₀) :
    Integrable (fun ω => (renewal μ hm ω).real A₀) μ :=
  integrable_toReal_condExpKernel (m:=m₀) hA

theorem renewal_integral (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (hD : MeasurableSet[m₀] D₀) (hA : MeasurableSet A₀) :
    ∫ ω in D₀, (renewal μ hm ω).real A₀ ∂μ = μ.real (D₀ ∩ A₀) := by
  have hi : Integrable (eventTest A₀) μ :=
    (eventTest_unit _).integrable (eventTest_measurable hA)
  have he : (fun ω => (renewal μ hm ω).real A₀) =ᵐ[μ] μ[eventTest A₀|m₀] :=
    condExpKernel_ae_eq_condExp hm hA
  rw [integral_congr_ae (ae_restrict_of_ae he),setIntegral_condExp hm hi hD,
    eventTest_integral _ hA,measureReal_restrict_apply hA,inter_comm]

end FPP3
