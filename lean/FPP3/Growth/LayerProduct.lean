module

public import Mathlib.MeasureTheory.Integral.Layercake
public import Mathlib.MeasureTheory.Measure.WithDensity

/-!
# Integrating the event form of positive association

The first layer integration uses a restriction to a level set. The second
uses the measure with density given by the first function.
-/

public section

open MeasureTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsFiniteMeasure P]
    {F G H : Ω → ℝ}

theorem layer_product_le (hf : Measurable F) (hg : Measurable G)
    (hf₀ : ∀ x, 0 ≤ F x) (hg₀ : ∀ x, 0 ≤ G x)
    (hi : Integrable F P) (hj : Integrable G P) (hk : Integrable H P)
    (hp : ∀ s t : ℝ, P.real {x | s ≤ F x} * P.real {x | t ≤ G x} ≤
      P.real ({x | s ≤ F x} ∩ {x | t ≤ G x}))
    (h : ∀ x, F x * G x ≤ H x) :
    (∫ x, F x ∂P) * (∫ x, G x ∂P) ≤ ∫ x, H x ∂P := by
  have hn : ∀ x, 0 ≤ H x := fun x => (mul_nonneg (hf₀ x) (hg₀ x)).trans (h x)
  apply (ENNReal.ofReal_le_ofReal_iff (integral_nonneg hn)).mp
  rw [ENNReal.ofReal_mul (integral_nonneg hf₀),
    ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ hf₀),
    ofReal_integral_eq_lintegral_ofReal hj (ae_of_all _ hg₀),
    ofReal_integral_eq_lintegral_ofReal hk (ae_of_all _ hn)]
  let Q := P.withDensity (fun x => ENNReal.ofReal (F x))
  refine le_trans (b := ∫⁻ x, ENNReal.ofReal (G x) ∂Q) ?_ ?_
  · rw [lintegral_eq_lintegral_meas_le P (ae_of_all _ hg₀) hg.aemeasurable,
      lintegral_eq_lintegral_meas_le Q (ae_of_all _ hg₀) hg.aemeasurable,
      ← lintegral_const_mul' _ _ (ne_of_lt hi.lintegral_lt_top)]
    refine lintegral_mono fun t => ?_
    have ht := measurableSet_le (measurable_const (a := t)) hg
    unfold Q
    rw [withDensity_apply _ ht, lintegral_eq_lintegral_meas_le _ (ae_of_all _ hf₀) hf.aemeasurable,
      lintegral_eq_lintegral_meas_le _ (ae_of_all _ hf₀) hf.aemeasurable,
      ← lintegral_mul_const' _ _ (measure_ne_top P _)]
    refine lintegral_mono fun s => ?_
    rw [Measure.restrict_apply (measurableSet_le measurable_const hf)]
    have he := hp s t
    rwa [measureReal_def,measureReal_def,measureReal_def,← ENNReal.toReal_mul,
      ENNReal.toReal_le_toReal (ENNReal.mul_ne_top (measure_ne_top _ _) (measure_ne_top _ _))
        (measure_ne_top _ _)] at he
  unfold Q
  rw [lintegral_withDensity_eq_lintegral_mul P hf.ennreal_ofReal hg.ennreal_ofReal]
  refine lintegral_mono fun x => ?_
  rw [Pi.mul_apply,← ENNReal.ofReal_mul (hf₀ x)]
  exact ENNReal.ofReal_le_ofReal (h x)

end FPP3
