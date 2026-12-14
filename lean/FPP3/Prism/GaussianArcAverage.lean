module

public import FPP3.Prism.GaussianArcIntegral

/-!
# Averaging over the arc parameter

All changes of variables are made at fixed time, followed by Fubini.
The integrability of the two-variable expression follows from its
nonnegativity and the common value of the time slices.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ] {P : Measure Ω}
  {Q : Measure Γ} {F : Ω × Γ → ℝ}

theorem integrable_nonnegative_prod [SFinite Q] (hm : Measurable F) (hp : ∀ z, 0 ≤ F z)
    (hi : ∀ x, Integrable (fun y => F (x,y)) Q)
    (he : Integrable (fun x => ∫ y, F (x,y) ∂Q) P) : Integrable F (P.prod Q) := by
  refine (integrable_prod_iff hm.aestronglyMeasurable).mpr ⟨ae_of_all _ hi,?_⟩
  simpa only [Real.norm_eq_abs,abs_of_nonneg (hp _)] using he

theorem preserving_integral_real {g : Ω → Γ} (hg : MeasurePreserving g P Q)
    {G : Γ → ℝ} (hm : Measurable G) : (∫ x, G (g x) ∂P) = ∫ y, G y ∂Q := by
  rw [← integral_map hg.measurable.aemeasurable hm.aestronglyMeasurable,hg.map_eq]

theorem gaussianArc_average {V : (ι → ℝ) × (ι → ℝ) → ℝ}
    (hm : Measurable V) (hp : ∀ z, 0 ≤ V z) (hi : Integrable V (normalPairLaw ι)) :
    let G := fun z : ℝ × ((ι → ℝ) × (ι → ℝ)) => V (gaussianArc z.1 z.2)
    Integrable G (unitTime.prod (normalPairLaw ι)) ∧
      (∫ z, (∫ t, G (t,z) ∂unitTime) ∂normalPairLaw ι) = ∫ z, V z ∂normalPairLaw ι := by
  intro G
  have he (t : ℝ) : (∫ z, G (t,z) ∂normalPairLaw ι) = ∫ z, V z ∂normalPairLaw ι :=
    preserving_integral_real (gaussianArc_preserving ι t) hm
  have hh : Integrable G (unitTime.prod (normalPairLaw ι)) := by
    refine integrable_nonnegative_prod (hm.comp (continuous_gaussianArc ι).measurable)
      (fun z => hp _) (fun t => ?_) ?_
    · exact ((gaussianArc_preserving ι t).integrable_comp hi.aestronglyMeasurable).mpr hi
    simp_rw [he]
    exact integrable_const _
  refine ⟨hh,?_⟩
  rw [← integral_prod_symm G hh,integral_prod G hh]
  simp_rw [he]
  simp

end FPP3
