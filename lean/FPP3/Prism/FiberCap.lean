module

public import FPP3.Prism.MassProduct
public import Mathlib.MeasureTheory.Measure.Prod

/-!
# An observable event with independent auxiliary randomness

Integrating one section at a time retains the conditional atom bound
under a product extension of the sample space.
-/

public section

open MeasureTheory ProbabilityTheory Set

namespace FPP3

variable {Ω Ξ : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
  {P : Measure Ω} {Q : Measure Ξ}
  [IsProbabilityMeasure P] [IsProbabilityMeasure Q] {α : ℝ} {L : Set (Ω × Ξ)}

theorem prod_real_bound (hL : MeasurableSet L) (hα : 0 ≤ α)
    (h : ∀ ω, Q.real (Prod.mk ω ⁻¹' L) ≤ α) : (P.prod Q).real L ≤ α := by
  have hh : (P.prod Q) L ≤ ENNReal.ofReal α := by
    rw [Measure.prod_apply hL]
    calc
      _ ≤ ∫⁻ _ : Ω, ENNReal.ofReal α ∂P := by
        apply lintegral_mono
        intro ω
        simpa only [measureReal_def, ENNReal.ofReal_toReal (measure_ne_top Q _)] using
          ENNReal.ofReal_le_ofReal (h ω)
      _ = _ := by rw [lintegral_const, measure_univ, mul_one]
  simpa only [measureReal_def, ENNReal.toReal_ofReal hα] using ENNReal.toReal_mono ENNReal.ofReal_ne_top hh

theorem extended_mass_bound (hm : m ≤ mΩ) (hα : 0 ≤ α) {E : Set Ω} {F : Set (Ω × Ξ)}
    (hE : MeasurableSet E) (hL : MeasurableSet L)
    (hl : ∀ x : Ξ, MeasurableSet[m] ((fun ω => (ω,x)) ⁻¹' L))
    (hcap : ∀ᵐ ω ∂P, eventMass P m E ω ≤ α)
    (h : F ⊆ (Prod.fst ⁻¹' E) ∩ L) : (P.prod Q).real F ≤ (P.prod Q).real L * α := by
  let G := (Prod.fst ⁻¹' E) ∩ L
  have hG : MeasurableSet G := (hE.preimage measurable_fst).inter hL
  have hh : (P.prod Q) G ≤ (P.prod Q) L * ENNReal.ofReal α := by
    rw [Measure.prod_apply_symm hG, Measure.prod_apply_symm hL,
      ← lintegral_mul_const _ (measurable_measure_prodMk_right hL)]
    apply lintegral_mono
    intro x
    have hu := mass_observable_bound (P := P) (F := (fun ω => (ω,x)) ⁻¹' G) hm hE (hl x) hcap
      (fun _ hz => hz)
    simpa only [measureReal_def, ENNReal.ofReal_mul ENNReal.toReal_nonneg,
      ENNReal.ofReal_toReal (measure_ne_top P _)] using ENNReal.ofReal_le_ofReal hu
  refine (measureReal_mono (show F ⊆ G from h)).trans ?_
  simpa only [measureReal_def, ENNReal.toReal_mul, ENNReal.toReal_ofReal hα] using
    ENNReal.toReal_mono (ENNReal.mul_ne_top (measure_ne_top _ _) ENNReal.ofReal_ne_top) hh

end FPP3
