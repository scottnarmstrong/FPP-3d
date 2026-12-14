module

public import FPP3.Prism.CutPrediction
public import FPP3.Prism.SampledTaylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A single comparison error for all displacements

The three charges are deterministic rounding and cut errors, the
probability of a bad fresh vector, and the full price range if the
original realization fails the alignment test.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

theorem cutError_nonneg {b c W ε u δ : ℝ} (hb : 0 ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hu : 0 ≤ u) (hδ : 0 ≤ δ) : 0 ≤ cutError b c W ε u δ := by
  have hw := zero_le_one.trans hW
  have hl : 0 ≤ coneSlope c := by linarith only [coneSlope_lower hc]
  unfold cutError
  positivity

theorem pathCurvature_nonneg (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) {a b D : ℝ}
    (ha : 0 < a) (hb : 0 ≤ b) (hD : 0 ≤ D) : 0 ≤ pathCurvature f a b D := by
  have hi : 0 ≤ ∫ x, f x ^ 2 := integral_nonneg fun _ => sq_nonneg _
  unfold pathCurvature
  positivity

variable {ι : Type*} [Fintype ι] {r Q δ : ℝ}
  {obs : WhiteNoiseConfig (Pt 2) × (ι → ℝ)}
  {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing ι)}

noncomputable def priceRange (Q δ : ℝ) : ℝ := -Q * log δ - -Q * log 4

noncomputable def contactError (r Q δ : ℝ) (G : Set (WhiteNoiseConfig (Pt 2)))
    (A : Set (Drawing ι)) (obs : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  r + Q * (4 * fiberMass (normalVector ι) A obs / δ) +
    (Prod.fst ⁻¹' Gᶜ).indicator (fun _ => priceRange Q δ) obs

theorem priceRange_nonneg (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) : 0 ≤ priceRange Q δ :=
  sub_nonneg.mpr (mul_le_mul_of_nonpos_left
    (log_le_log hδ (hδ'.trans (by norm_num))) (neg_nonpos.mpr hQ.le))

theorem contactError_good (r Q δ : ℝ) (A : Set (Drawing ι)) (h : obs.1 ∈ G) :
    contactError r Q δ G A obs = r + Q * (4 * fiberMass (normalVector ι) A obs / δ) := by
  have hh : obs ∉ Prod.fst ⁻¹' Gᶜ := fun h' => h' h
  rw [contactError,indicator_of_notMem hh,add_zero]

theorem contactError_bad (hr : 0 ≤ r) (hQ : 0 < Q) (hδ : 0 < δ) (A : Set (Drawing ι))
    (h : obs.1 ∉ G) : priceRange Q δ ≤ contactError r Q δ G A obs := by
  have hh : obs ∈ Prod.fst ⁻¹' Gᶜ := h
  rw [contactError,indicator_of_mem hh]
  have hm : 0 ≤ fiberMass (normalVector ι) A obs := measureReal_nonneg
  exact le_add_of_nonneg_left (by positivity)

theorem contactError_nonneg (hr : 0 ≤ r) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (G : Set (WhiteNoiseConfig (Pt 2))) (A : Set (Drawing ι))
    (obs : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : 0 ≤ contactError r Q δ G A obs := by
  by_cases h : obs.1 ∈ G
  · rw [contactError_good r Q δ A h]
    have hm : 0 ≤ fiberMass (normalVector ι) A obs := measureReal_nonneg
    positivity
  exact (priceRange_nonneg hQ hδ hδ').trans (contactError_bad hr hQ hδ A h)

theorem measurable_contactError (r Q δ : ℝ) (hG : MeasurableSet G) (hA : MeasurableSet A) :
    Measurable (contactError r Q δ G A) :=
  (measurable_const.add (measurable_const.mul
    ((measurable_const.mul (measurable_fiberMass _ hA)).div_const δ))).add
      (measurable_const.indicator (hG.compl.preimage measurable_fst))

theorem contactError_integrable (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (r Q δ : ℝ) (hG : MeasurableSet G) (hA : MeasurableSet A) :
    Integrable (contactError r Q δ G A) (μ.prod (normalVector ι)) :=
  ((integrable_const _).add ((((fiberMass_integrable hA).const_mul 4).div_const δ).const_mul Q)).add
    ((integrable_const _).indicator (hG.compl.preimage measurable_fst))

theorem contactError_integral (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (r Q δ : ℝ) (hG : MeasurableSet G) (hA : MeasurableSet A) :
    (∫ obs, contactError r Q δ G A obs ∂μ.prod (normalVector ι)) =
      r + Q * (4 * (drawLaw μ ι).real A / δ) + μ.real Gᶜ * priceRange Q δ := by
  let R := normalVector ι
  have hi : Integrable (fiberMass R A) (μ.prod R) := fiberMass_integrable hA
  have hj := ((hi.const_mul 4).div_const δ).const_mul Q
  have hk : Integrable (fun z => r + Q * (4 * fiberMass R A z / δ)) (μ.prod R) :=
    (integrable_const _).add hj
  have he : (μ.prod R).real (Prod.fst ⁻¹' Gᶜ) = μ.real Gᶜ :=
    measurePreserving_fst.measureReal_preimage hG.compl.nullMeasurableSet
  unfold contactError
  rw [integral_add hk
    ((integrable_const _).indicator (hG.compl.preimage measurable_fst)),
    integral_indicator (hG.compl.preimage measurable_fst), setIntegral_const, smul_eq_mul, he,
    integral_add (integrable_const _) hj, integral_const, probReal_univ, one_smul,
    integral_const_mul, integral_div, integral_const_mul, fiberMass_integral _ hA]

end FPP3
