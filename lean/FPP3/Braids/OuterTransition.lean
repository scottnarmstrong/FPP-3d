module

public import FPP3.Braids.ConditionalPairLaw
public import FPP3.Braids.LoweringRenewal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dominating arbitrary sets along a Markov transition
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω : Type*} {m₀ m₁ m₂ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ] {κ : Kernel Ω Ω} [IsMarkovKernel κ]
    {A B D G F S : Set Ω} {L R : Ω → Ω → Prop} {p q C c : ℝ} {n i j : ℕ}


theorem kernel_outer_transition (h : ∀ᵐ z ∂(μ ⊗ₘ κ), z.1 ∈ F → z.2 ∈ G) :
    μ.real F ≤ (μ ⊗ₘ κ).snd.real G := by
  let T := toMeasurable (μ ⊗ₘ κ).snd G
  let E := {x | 1 ≤ (κ x).real T}
  have ht := measurableSet_toMeasurable (μ ⊗ₘ κ).snd G
  have he : MeasurableSet E :=
    measurableSet_le measurable_const (κ.measurable_coe ht).ennreal_toReal
  have hf : F ≤ᵐ[μ] E := by
    filter_upwards [Measure.ae_ae_of_ae_compProd h] with x hx
    intro hx'
    have hT : T =ᵐ[κ x] univ := by
      filter_upwards [hx] with y hy
      exact propext ⟨fun _ => trivial,fun _ => subset_toMeasurable _ _ (hy hx')⟩
    exact le_of_eq (probReal_univ.symm.trans (measureReal_congr hT).symm)
  have he' : μ.real E ≤ (μ ⊗ₘ κ).real (E ×ˢ T) := by
    rw [rectangle_kernel μ κ he ht]
    have hi := setIntegral_mono_on (μ:=μ) (s:=E) (integrable_const (1:ℝ)).integrableOn
      (kernel_cost_integrable μ κ ht).integrableOn he (fun x hx => hx)
    simpa only [setIntegral_const,smul_eq_mul,mul_one] using hi
  calc
    μ.real F ≤ μ.real E := ENNReal.toReal_mono (measure_ne_top μ E) (measure_mono_ae hf)
    _ ≤ (μ ⊗ₘ κ).real (E ×ˢ T) := he'
    _ ≤ (μ ⊗ₘ κ).real (univ ×ˢ T) :=
      measureReal_mono (Set.prod_mono (subset_univ E) le_rfl)
    _ = (μ ⊗ₘ κ).snd.real T := (snd_real _ ht).symm
    _ = (μ ⊗ₘ κ).snd.real G :=
      congrArg ENNReal.toReal (measure_toMeasurable (μ:=(μ ⊗ₘ κ).snd) G)

theorem conditional_outer_transition (hA : MeasurableSet A)
    (hκ : (μ ⊗ₘ κ).snd = μ[|A])
    (h : ∀ᵐ z ∂(μ ⊗ₘ κ), z.1 ∈ D → z.2 ∈ D ∧ L z.1 z.2)
    (hf : ∀ x ∈ F, ∀ y, L x y → y ∉ B → y ∈ G) :
    μ.real (D ∩ F) ≤ (μ.real (D ∩ (A ∩ B)) + μ.real (D ∩ A ∩ G)) / μ.real A := by
  have hh : ∀ᵐ z ∂(μ ⊗ₘ κ), z.1 ∈ D ∩ F → z.2 ∈ D ∩ (B ∪ G) := by
    filter_upwards [h] with z hz
    rintro ⟨hd,hx⟩
    exact ⟨(hz hd).1,or_iff_not_imp_left.mpr (hf _ hx _ (hz hd).2)⟩
  apply (kernel_outer_transition hh).trans
  rw [hκ,cond_real_apply _ hA]
  apply div_le_div_of_nonneg_right _ measureReal_nonneg
  exact (measureReal_mono (by grind)).trans (measureReal_union_le _ _)

end FPP3
