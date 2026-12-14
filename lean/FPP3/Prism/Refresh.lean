module

public import FPP3.Prism.RegionalObservation

/-!
# Resampling from a noisy observation

A fresh independent vector supplies the missing coordinates. The
resulting configuration has the original distribution. Coupling
several observation schemes uses exactly the same fresh vector.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [MeasureSpace E] [BorelSpace E] [Fintype ι]
  {U : ι → 𝓓((⊤ : Opens E), ℝ)} {a b : ι → ℝ}
  {F : WhiteNoiseConfig E → ℝ} {S : Set E}

/-- Complete an observation with independent fresh coordinates. -/
noncomputable def refreshNoise (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ)
    (z : WhiteNoiseConfig E × (ι → ℝ)) (y : ι → ℝ) : WhiteNoiseConfig E :=
  (noiseObservation U a b ((noiseObservation U a b z).1, y)).1

/-- Average a fixed observable over the missing coordinates. -/
noncomputable def freshAverage (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ)
    (F : WhiteNoiseConfig E → ℝ) (z : WhiteNoiseConfig E × (ι → ℝ)) : ℝ :=
  ∫ y, F (refreshNoise U a b z y) ∂normalVector ι

theorem measurable_refreshNoise (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ) :
    Measurable (Function.uncurry (refreshNoise U a b)) := by
  have hm := measurable_noiseObservation U a b
  exact hm.fst.comp ((hm.fst.comp measurable_fst).prodMk measurable_snd)

theorem measurable_freshAverage (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ)
    (hF : Measurable F) : Measurable (freshAverage U a b F) := by
  have hm : StronglyMeasurable (Function.uncurry (fun z y => F (refreshNoise U a b z y))) :=
    (hF.comp (measurable_refreshNoise U a b)).stronglyMeasurable
  exact hm.integral_prod_right.measurable

theorem regional_freshAverage (hU : ObservedIn U a b S)
    (hF : Measurable[regionInfo S] F) (x : ι → ℝ) :
    Measurable[regionInfo S] fun ν => freshAverage U a b F (ν, x) := by
  let : MeasurableSpace (WhiteNoiseConfig E) := regionInfo S
  have h₁ : Measurable (fun ν => (noiseObservation U a b (ν, x)).1) :=
    regional_noiseObservation hU measurable_id measurable_const
  have h₂ : Measurable (Function.uncurry (fun ν y => refreshNoise U a b (ν, x) y)) :=
    regional_noiseObservation hU (h₁.comp measurable_fst) measurable_snd
  have hm : StronglyMeasurable (Function.uncurry (fun ν y => F (refreshNoise U a b (ν,x) y))) :=
    (hF.comp h₂).stronglyMeasurable
  exact hm.integral_prod_right.measurable

variable [IsLocallyFiniteMeasure (volume : Measure E)]

theorem refreshNoise_preserving {μ : Measure (WhiteNoiseConfig E)}
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (h : ∀ i, a i ^ 2 + b i ^ 2 = 1) :
    MeasurePreserving (Function.uncurry (refreshNoise U a b))
      ((μ.prod (normalVector ι)).prod (normalVector ι)) μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hp := measurePreserving_fst.comp (noiseObservation_preserving hμ hU h)
  exact hp.comp (hp.prod (.id _))

theorem freshAverage_observation (hU : OrthoTests U) (h : ∀ i, a i ^ 2 + b i ^ 2 = 1)
    (F : WhiteNoiseConfig E → ℝ) (z : WhiteNoiseConfig E × (ι → ℝ)) :
    freshAverage U a b F (noiseObservation U a b z) =
      ∫ y, F (noiseObservation U a b (z.1, y)).1 ∂normalVector ι := by
  simp only [freshAverage, refreshNoise, noiseObservation_involution hU h z]

end FPP3
