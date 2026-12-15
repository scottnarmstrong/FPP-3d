module

public import FPP3.Braids.ExteriorRenewal
public import Mathlib.Probability.Kernel.Composition.IntegralCompProd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Evaluating a two-stage conditional change of law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]
variable {κ : Kernel Ω Ω} [IsMarkovKernel κ]


omit [StandardBorelSpace Ω] in
theorem rectangle_kernel (μ : Measure Ω) [IsProbabilityMeasure μ]
    (κ : Kernel Ω Ω) [IsMarkovKernel κ] (hA : MeasurableSet A) (hB : MeasurableSet B) :
    (μ ⊗ₘ κ).real (A ×ˢ B) = ∫ x in A, (κ x).real B ∂μ := by
  have hh := Measure.setIntegral_compProd (μ:=μ) (κ:=κ) (f:=fun _ => (1:ℝ)) hA hB
    (integrable_const _).integrableOn
  simpa only [setIntegral_const,smul_eq_mul,mul_one] using hh

omit [StandardBorelSpace Ω] in
theorem kernel_cost_integrable (μ : Measure Ω) [IsProbabilityMeasure μ]
    (κ : Kernel Ω Ω) [IsMarkovKernel κ] (hB : MeasurableSet B) :
    Integrable (fun x => (κ x).real B) μ := by
  refine Integrable.of_bound ((κ.measurable_coe hB).ennreal_toReal.aestronglyMeasurable) 1 ?_
  exact ae_of_all _ fun x => by
    rw [Real.norm_of_nonneg measureReal_nonneg]
    exact (measureReal_mono (subset_univ B)).trans_eq probReal_univ

theorem renewal_rectangle (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hm : m₀ ≤ mΩ) (κ : Kernel Ω Ω) [IsMarkovKernel κ] (hB : MeasurableSet B) :
    (fun ω => (renewal μ hm ω ⊗ₘ κ).real (univ ×ˢ B)) =ᵐ[μ]
      μ[fun y => (κ y).real B|m₀] := by
  have hh := condExp_ae_eq_integral_condExpKernel hm (kernel_cost_integrable μ κ hB)
  filter_upwards [hh] with ω hw
  rw [rectangle_kernel _ _ MeasurableSet.univ hB,setIntegral_univ]
  exact hw.symm

end FPP3
