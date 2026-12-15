module

public import FPP3.Braids.MatchingRelations
public import FPP3.Braids.ResampledPair
public import FPP3.Braids.RenewalSwap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrating a weight on the first observation over a measurable relation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {F : Ω → ProfilePair}
    {κ : Kernel Ω Ω} {x y : Ω} {π₀ : Equiv.Perm Bool} {p c M : ℝ}
    {V : Set (Ω × Ω)} {G : Ω × Ω → ℝ}
variable [IsProbabilityMeasure μ] [IsMarkovKernel κ]


noncomputable def relationCost (V : Set (Ω × Ω)) (f : Ω → ℝ) :=
  V.indicator (fun z => f z.1)

theorem relationCost_measurable (hV : MeasurableSet V) (hf : Measurable f) :
    Measurable (relationCost V f) :=
  (hf.comp measurable_fst).indicator hV

theorem relationCost_integrable (κ : Kernel Ω Ω) [IsMarkovKernel κ]
    (hV : MeasurableSet V) (hf : Integrable f μ) :
    Integrable (relationCost V f) (μ ⊗ₘ κ) := by
  have he : MeasurePreserving Prod.fst (μ ⊗ₘ κ) μ :=
    ⟨measurable_fst,Measure.fst_compProd _ _⟩
  exact (he.integrable_comp_of_integrable hf).indicator hV

theorem relationCost_integral (κ : Kernel Ω Ω) [IsMarkovKernel κ]
    (hV : MeasurableSet V) (hf : Integrable f μ) :
    (∫ z, relationCost V f z ∂(μ ⊗ₘ κ)) =
      ∫ x, f x * (κ x).real (Prod.mk x ⁻¹' V) ∂μ := by
  rw [Measure.integral_compProd (relationCost_integrable κ hV hf)]
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  have he : (fun y => relationCost V f (x,y)) =
      (Prod.mk x ⁻¹' V).indicator (fun _ => f x) := by
    funext y
    by_cases h : (x,y) ∈ V <;> simp [relationCost,h]
  dsimp only
  rw [he,integral_indicator (measurable_prodMk_left hV),setIntegral_const,
    smul_eq_mul,mul_comm]

theorem swapRelation_integral (κ : Kernel Ω Ω) [IsMarkovKernel κ]
    (hF : Measurable F) (hA : MeasurableSet A) (hU : MeasurableSet U)
    (hf : Integrable f μ) :
    (∫ z, relationCost (swapRelation F A U) f z ∂(μ ⊗ₘ κ)) =
      ∫ x, f x * swapChance κ F A U x ∂μ := by
  rw [relationCost_integral κ (swapRelation_measurable hF hA hU) hf]
  simp only [swapRelation_mass]

end FPP3
