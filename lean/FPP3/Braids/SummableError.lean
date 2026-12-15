module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.Lebesgue.Markov
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summable square-integral errors yield almost sure convergence
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Real
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℕ → Ω → ℝ} {G : Ω → ℝ}


theorem summable_integrals_ae (hi : ∀ k, Integrable (F k) P) (hn : ∀ k x, 0 ≤ F k x)
    (hs : Summable (fun k => ∫ x, F k x ∂P)) :
    ∀ᵐ x ∂P, Summable (fun k => F k x) := by
  let A := fun k x => ENNReal.ofReal (F k x)
  have hm (k) : AEMeasurable (A k) P := (hi k).aemeasurable.ennreal_ofReal
  have he (k) : (∫⁻ x, A k x ∂P) = ENNReal.ofReal (∫ x, F k x ∂P) :=
    (ofReal_integral_eq_lintegral_ofReal (hi k) (Eventually.of_forall (hn k))).symm
  have hh : (∫⁻ x, ∑' k, A k x ∂P) ≠ ∞ := by
    rw [lintegral_tsum hm]
    simp_rw [he]
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => integral_nonneg (hn k)) hs]
    exact ENNReal.ofReal_ne_top
  filter_upwards [ae_lt_top' (AEMeasurable.tsum hm) hh] with x hx
  simpa only [A,ENNReal.toReal_ofReal (hn _ _)] using ENNReal.summable_toReal hx.ne

theorem summable_square_error (hi : ∀ k, Integrable (fun x => (F k x - G x)^2) P)
    (hs : Summable (fun k => ∫ x, (F k x - G x)^2 ∂P)) :
    ∀ᵐ x ∂P, Tendsto (fun k => F k x) atTop (𝓝 (G x)) := by
  filter_upwards [summable_integrals_ae hi (fun _ _ => sq_nonneg _) hs] with x hx
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  simpa only [Real.sqrt_sq_eq_abs,Real.sqrt_zero,Real.norm_eq_abs] using hx.tendsto_atTop_zero.sqrt

end FPP3
