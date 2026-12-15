module

public import FPP3.Braids.RelationCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integration estimates for a reversible transition with errors in either observation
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


def ExchangeableKernel (μ : Measure Ω) (κ : Kernel Ω Ω) : Prop :=
  MeasurePreserving Prod.swap (μ ⊗ₘ κ) (μ ⊗ₘ κ)

omit [IsProbabilityMeasure μ] [IsMarkovKernel κ] in
theorem integral_of_preserving {Ξ : Type*} [MeasurableSpace Ξ] {P : Measure Ξ}
    {T : Ξ → Ω} (h : MeasurePreserving T P μ) (hf : Integrable f μ) :
    (∫ x, (f ∘ T) x ∂P) = ∫ y, f y ∂μ := by
  have hh : AEStronglyMeasurable f (P.map T) := by rw [h.map_eq]; exact hf.aestronglyMeasurable
  simp only [Function.comp_apply]
  rw [← integral_map h.measurable.aemeasurable hh,h.map_eq]

theorem ExchangeableKernel.signed (he : ExchangeableKernel μ κ)
    (hG : Measurable G) (hi : Integrable G (μ ⊗ₘ κ))
    (hf : Measurable f) (hf' : Integrable f μ)
    (h : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), |G (x,y) + G (y,x)| ≤ f x + f y) :
    |∫ z, G z ∂(μ ⊗ₘ κ)| ≤ ∫ x, f x ∂μ := by
  have h₁ : MeasurePreserving Prod.fst (μ ⊗ₘ κ) μ :=
    ⟨measurable_fst,Measure.fst_compProd _ _⟩
  have h₂ : MeasurePreserving Prod.snd (μ ⊗ₘ κ) μ := h₁.comp he
  have h₃ : MeasurePreserving Prod.swap (μ ⊗ₘ κ) (μ ⊗ₘ κ) := he
  have hh : ∀ᵐ z ∂(μ ⊗ₘ κ), |G z + G z.swap| ≤ f z.1 + f z.2 :=
    (Measure.ae_compProd_iff (measurableSet_le (continuous_abs.measurable.comp (hG.add (hG.comp measurable_swap)))
      ((hf.comp measurable_fst).add (hf.comp measurable_snd)))).mpr h
  have hi' := h₃.integrable_comp_of_integrable hi
  have h₄ := h₁.integrable_comp_of_integrable hf'
  have h₅ := h₂.integrable_comp_of_integrable hf'
  have ha := integral_mono_ae (hi.add hi').abs (h₄.add h₅) hh
  have hb := abs_integral_le_integral_abs.trans ha
  rw [integral_add' hi hi',integral_of_preserving h₃ hi,integral_add' h₄ h₅,
    integral_of_preserving h₁ hf',integral_of_preserving h₂ hf'] at hb
  exact abs_le.mpr ⟨by linarith only [(abs_le.mp hb).1],by linarith only [(abs_le.mp hb).2]⟩

theorem ExchangeableKernel.charge (he : ExchangeableKernel μ κ)
    (hG : Measurable G) (hi : Integrable G (μ ⊗ₘ κ))
    (hf : Measurable f) (hf' : Integrable f μ)
    (hg : Measurable g) (hg' : Integrable g μ)
    (hh : Measurable h) (hh' : Integrable h μ)
    (ht : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), G (x,y) ≤ f y + g x + h y) :
    (∫ z, G z ∂(μ ⊗ₘ κ)) ≤ (∫ x, f x ∂μ) + (∫ x, g x ∂μ) + ∫ x, h x ∂μ := by
  have h₁ : MeasurePreserving Prod.fst (μ ⊗ₘ κ) μ :=
    ⟨measurable_fst,Measure.fst_compProd _ _⟩
  have h₂ : MeasurePreserving Prod.snd (μ ⊗ₘ κ) μ := h₁.comp he
  have hu : ∀ᵐ z ∂(μ ⊗ₘ κ), G z ≤ f z.2 + g z.1 + h z.2 :=
    (Measure.ae_compProd_iff (measurableSet_le hG
      (((hf.comp measurable_snd).add (hg.comp measurable_fst)).add (hh.comp measurable_snd)))).mpr ht
  have h₃ := h₂.integrable_comp_of_integrable hf'
  have h₄ := h₁.integrable_comp_of_integrable hg'
  have h₅ := h₂.integrable_comp_of_integrable hh'
  refine (integral_mono_ae hi ((h₃.add h₄).add h₅) hu).trans_eq ?_
  rw [integral_add' (h₃.add h₄) h₅,integral_add' h₃ h₄,
    integral_of_preserving h₂ hf',integral_of_preserving h₁ hg',integral_of_preserving h₂ hh']

end FPP3
