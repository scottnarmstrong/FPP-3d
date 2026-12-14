module

public import FPP3.Prism.FiberCap
public import FPP3.Prism.Refresh

/-!
# Unlikely observations giving a small conditional mean

A nonnegative bounded function is unlikely to be large at the
original input if its mean over the missing coordinates is small.
The integral is a concrete product integral for every observation.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  [Fintype ι] {U : ι → 𝓓((⊤ : Opens E), ℝ)} {a b : ι → ℝ}
  {F : WhiteNoiseConfig E → ℝ} {μ : Measure (WhiteNoiseConfig E)} {c D t : ℝ}

theorem freshAverage_small (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (h : ∀ i, a i ^ 2 + b i ^ 2 = 1)
    (hF : Measurable F) (hb : ∀ ν, 0 ≤ F ν ∧ F ν ≤ D)
    (hc : 0 < c) (ht : 0 ≤ t) :
    (μ.prod (normalVector ι)).real {z | c ≤ F z.1 ∧ freshAverage U a b F z < t} ≤ t / c := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let A := {z | c ≤ F z.1 ∧ freshAverage U a b F z < t}
  have hA : MeasurableSet A :=
    (measurableSet_le measurable_const (hF.comp measurable_fst)).inter
      (measurableSet_lt (measurable_freshAverage _ _ _ hF) measurable_const)
  have hp := noiseObservation_preserving hμ hU h
  rw [← hp.measureReal_preimage hA.nullMeasurableSet]
  apply prod_real_bound (hA.preimage hp.measurable) (div_nonneg ht hc.le)
  intro ν
  let g := fun y => F (noiseObservation U a b (ν, y)).1
  let G := normalVector ι
  have hm : Measurable g := hF.comp (hp.measurable.fst.comp measurable_prodMk_left)
  have hn : ∀ y, 0 ≤ g y := fun y => (hb _).1
  have hi : Integrable g G :=
    Integrable.of_bound hm.aestronglyMeasurable D (Filter.Eventually.of_forall fun y => by
      rw [Real.norm_eq_abs, abs_of_nonneg (hn y)]
      exact (hb _).2)
  by_cases hh : (∫ y, g y ∂G) < t
  · rw [le_div_iff₀' hc]
    refine le_trans (mul_le_mul_of_nonneg_left (measureReal_mono ?_) hc.le)
      ((mul_meas_ge_le_integral_of_nonneg (Filter.Eventually.of_forall hn) hi c).trans hh.le)
    exact fun _ hy => hy.1
  have he : Prod.mk ν ⁻¹' (noiseObservation U a b ⁻¹' A) = ∅ := by
    refine Set.eq_empty_of_forall_notMem fun y hy => hh ?_
    have hl := hy.2
    rw [freshAverage_observation hU h] at hl
    exact hl
  rw [he, measureReal_empty]
  exact div_nonneg ht hc.le

end FPP3
