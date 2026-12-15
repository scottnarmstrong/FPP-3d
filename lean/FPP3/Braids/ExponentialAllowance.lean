module

public import FPP3.Braids.CanonicalMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Turning a deterministic allowance into a moment bound
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ} {M C A χ U L Q s t u : ℝ}
open IsotropicVariance.Cited

theorem exponential_allowance {Y : Ω → ℝ} {H R : ℝ} (hR : 0 < R) (hQ : 0 < Q)
    (h : IsOs P 1 (1/R * Q) (fun ω => Y ω - H*Q)) :
    Integrable (fun ω => exp (R * Y ω / Q)) P ∧
      (∫ ω, exp (R * Y ω / Q) ∂P) ≤ exp (R * H) * 2 := by
  let V := fun ω => exp (max (Y ω - H*Q) 0 / (1/R*Q))
  have he : (∫⁻ ω, ENNReal.ofReal (V ω) ∂P) ≤ 2 := by
    simpa only [Real.rpow_one] using h.2
  have hb : (∫⁻ ω, ENNReal.ofReal (exp (R * Y ω / Q)) ∂P) ≤
      ENNReal.ofReal (exp (R * H) * 2) := by
    calc
      _ ≤ ∫⁻ ω, ENNReal.ofReal (exp (R*H)) * ENNReal.ofReal (V ω) ∂P := by
        refine lintegral_mono fun ω => ?_
        rw [← ENNReal.ofReal_mul (exp_pos _).le]
        refine ENNReal.ofReal_le_ofReal ?_
        unfold V
        rw [← exp_add]
        refine exp_le_exp.mpr ?_
        calc
          _ = R*H + (Y ω-H*Q)/(1/R*Q) := by field_simp; ring
          _ ≤ _ := add_le_add le_rfl (div_le_div_of_nonneg_right
            (le_max_left _ _) (by positivity))
      _ ≤ _ := by
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
          ENNReal.ofReal_mul (exp_pos _).le,show ENNReal.ofReal (2:ℝ) = 2 by norm_num]
        exact mul_le_mul_right he _
  have hm : AEMeasurable Y P := by
    simpa only [sub_add_cancel] using h.1.add_const (H*Q)
  have hi := (((aemeasurable_const (b := R)).mul hm).div_const Q).exp.aestronglyMeasurable
  have hp : 0 ≤ᵐ[P] (fun ω => exp (R * Y ω / Q)) := ae_of_all _ fun _ => (exp_pos _).le
  exact ⟨⟨hi,(hasFiniteIntegral_iff_ofReal hp).mpr (hb.trans_lt ENNReal.ofReal_lt_top)⟩,
    (integral_eq_lintegral_of_nonneg_ae hp hi).trans_le
      (ENNReal.toReal_le_of_le_ofReal (by positivity) hb)⟩

end FPP3
