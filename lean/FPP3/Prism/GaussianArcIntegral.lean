module

public import FPP3.Prism.GaussianArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Representing Gaussian fluctuations by projections of the gradient

Almost every pair admits the integral identity. Local Lipschitz
continuity suffices, so it remains valid after composing a Lipschitz
observable with a smooth exponential.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

noncomputable def unitTime : Measure ℝ := volume.restrict (Ioc 0 1)

instance unitTime_probability : IsProbabilityMeasure unitTime where
  measure_univ := by simp [unitTime,Real.volume_Ioc]

noncomputable def gaussianVelocity (F : (ι → ℝ) → ℝ) (z : (ι → ℝ) × (ι → ℝ)) : ℝ :=
  π/2 * ∑ i, z.2 i * coordinateGradient F z.1 i

theorem measurable_gaussianVelocity (F : (ι → ℝ) → ℝ) :
    Measurable (gaussianVelocity F) := by
  have hh := measurable_coordinateGradient F
  unfold gaussianVelocity
  fun_prop

variable {F : (ι → ℝ) → ℝ}

theorem gaussianArc_hasDerivAt_comp (z : (ι → ℝ) × (ι → ℝ)) (t : ℝ)
    (h : DifferentiableAt ℝ F (gaussianArc t z).1) :
    HasDerivAt (fun u => F (gaussianArc u z).1) (-gaussianVelocity F (gaussianArc t z)) t := by
  have he := h.hasFDerivAt.comp_hasDerivAt t (gaussianArc_hasDerivAt z t)
  rw [map_smul,smul_eq_mul,neg_mul,fderiv_eq_sum] at he
  exact he

theorem gaussianArc_integral (hf : LocallyLipschitz F)
    (hd : ∀ᵐ x ∂normalVector ι, DifferentiableAt ℝ F x) :
    ∀ᵐ z ∂normalPairLaw ι,
      Integrable (fun t => gaussianVelocity F (gaussianArc t z)) unitTime ∧
      (∫ t, gaussianVelocity F (gaussianArc t z) ∂unitTime) = F z.1 - F z.2 := by
  filter_upwards [gaussianArc_ae hd] with z hz
  let f := fun t => F (gaussianArc t z).1
  have hh : AbsolutelyContinuousOnInterval f 0 1 := gaussianArc_first_ac hf z
  have he : (fun t => gaussianVelocity F (gaussianArc t z)) =ᵐ[unitTime]
      fun t => -deriv f t := by
    filter_upwards [ae_restrict_of_ae hz] with t ht
    rw [show deriv f t = _ from (gaussianArc_hasDerivAt_comp z t ht).deriv,neg_neg]
  refine ⟨(hh.intervalIntegrable_deriv.1.neg).congr he.symm,?_⟩
  rw [integral_congr_ae he,integral_neg,unitTime,← intervalIntegral.integral_of_le zero_le_one,
    hh.integral_deriv_eq_sub]
  simp [f,gaussianArc,neg_sub]

end FPP3
