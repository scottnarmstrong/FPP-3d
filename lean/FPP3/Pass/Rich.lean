module

public import FPP3.Slots.Stage
import Mathlib.Tactic.Linarith

/-!
# The cost of losing half the conditional mass

For an input outside the rich set, the conditional probability of
missing the compact graph is at least one half. Integrating over the
selected inputs compares the two failure probabilities.
-/

public section

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o : ℚ} {z : BraidSpace}
  {H ε ζ Λ δ : ℝ} {L : SlotLayer ν o z H ε ζ Λ δ} {D F : Set RationalField}

theorem SlotStage.meas (T : SlotStage L F) : MeasurableSet T.rich :=
  measurableSet_le measurable_const
    (Kernel.measurable_kernel_prodMk_left (κ := L.κ) T.compact.measurableSet).ennreal_toReal

private theorem SlotStage.miss (T : SlotStage L F) {x : RationalField}
    (hx : x ∈ D ∩ T.richᶜ) :
    ENNReal.ofReal (1 / 2) ≤ (L.κ x) (Prod.mk x ⁻¹' (Prod.fst ⁻¹' D ∩ T.graphᶜ)) := by
  have he : Prod.mk x ⁻¹' (Prod.fst ⁻¹' D ∩ T.graphᶜ) = {y | (x, y) ∈ T.graph}ᶜ := by
    ext y
    exact and_iff_right hx.1
  have hm : MeasurableSet {y | (x, y) ∈ T.graph} :=
    T.compact.measurableSet.preimage measurable_prodMk_left
  have hh : (L.κ x).real {y | (x, y) ∈ T.graph} < 1 / 2 := not_le.mp hx.2
  rw [he]
  apply ENNReal.ofReal_le_of_le_toReal
  change 1 / 2 ≤ (L.κ x).real {y | (x, y) ∈ T.graph}ᶜ
  rw [measureReal_compl hm, probReal_univ]
  linarith only [hh]

theorem SlotStage.loss (T : SlotStage L F) (hD : MeasurableSet D) :
    ν.toMeasure.real (D ∩ T.richᶜ) ≤ 2 * L.R.toMeasure.real (Prod.fst ⁻¹' D ∩ T.graphᶜ) := by
  have hm := (measurable_fst hD).inter T.compact.measurableSet.compl
  have hh : ENNReal.ofReal (1 / 2) * ν.toMeasure (D ∩ T.richᶜ) ≤
      L.R.toMeasure (Prod.fst ⁻¹' D ∩ T.graphᶜ) := by
    rw [← L.kernel, Measure.compProd_apply hm, ← setLIntegral_const]
    exact (setLIntegral_mono' (hD.inter T.meas.compl) (fun _ hx => T.miss hx)).trans
      (setLIntegral_le_lintegral _ _)
  have he := ENNReal.toReal_mono (measure_ne_top _ _) hh
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (by norm_num)] at he
  unfold Measure.real
  linarith only [he]

end FPP3
