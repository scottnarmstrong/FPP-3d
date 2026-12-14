module

public import FPP3.Prism.GaussianRotation

/-!
# A Gaussian observation of the medium

Rotate each selected coordinate with an independent Gaussian, retaining
the complementary distribution unchanged. The first output has the
white-noise law, independently of the second output. Applying the same
map again recovers the original noise.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [MeasureSpace E] [BorelSpace E] [Fintype ι]
  {U : ι → 𝓓((⊤ : Opens E), ℝ)} {a b : ι → ℝ}

/-- The new configuration and the complementary Gaussian vector. -/
noncomputable def noiseObservation (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ)
    (z : WhiteNoiseConfig E × (ι → ℝ)) : WhiteNoiseConfig E × (ι → ℝ) :=
  let v := normalPair a b (noiseVector U z.1, z.2)
  (noiseShift U (noiseData U z.1) v.1, v.2)

theorem measurable_noiseObservation (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ) :
    Measurable (noiseObservation U a b) := by
  have hm : Measurable (fun z : WhiteNoiseConfig E × (ι → ℝ) =>
      normalPair a b (noiseVector U z.1, z.2)) :=
    (measurable_normalPair _ _).comp
      (((measurable_noiseVector U).comp measurable_fst).prodMk measurable_snd)
  exact ((measurable_noiseShift _).comp
    (((measurable_noiseData U).comp measurable_fst).prodMk hm.fst)).prodMk hm.snd

theorem noiseObservation_shift (U : ι → 𝓓((⊤ : Opens E), ℝ)) (a b : ι → ℝ)
    (ν : WhiteNoiseConfig E) (x : ι → ℝ) :
    (noiseObservation U a b (ν, x)).1 =
      noiseShift U ν (a * noiseVector U ν + b * x - noiseVector U ν) := by
  let v := a * noiseVector U ν + b * x
  change noiseShift U (noiseData U ν) v =
    noiseShift U ν (v - noiseVector U ν)
  have he := noiseShift_add U (noiseData U ν) (noiseVector U ν) (v - noiseVector U ν)
  rw [noiseShift_reconstruct, add_sub_cancel] at he
  exact he.symm

variable [IsLocallyFiniteMeasure (volume : Measure E)]

theorem noiseObservation_involution (hU : OrthoTests U) (h : ∀ i, a i ^ 2 + b i ^ 2 = 1) :
    Function.Involutive (noiseObservation U a b) := by
  rintro ⟨ν,x⟩
  let v := normalPair a b (noiseVector U ν, x)
  have he : noiseData U (noiseData U ν) = noiseData U ν := by
    have hh := noiseData_shift hU (noiseData U ν) (noiseVector U ν)
    rw [noiseShift_reconstruct] at hh
    exact hh.symm
  have hv : noiseVector U (noiseShift U (noiseData U ν) v.1) = v.1 := by
    rw [noiseVector_shift hU, noiseVector_data hU, zero_add]
  have hi : normalPair a b (v.1, v.2) = (noiseVector U ν, x) :=
    normalPair_involution h (noiseVector U ν, x)
  change noiseObservation U a b (noiseShift U (noiseData U ν) v.1, v.2) = _
  unfold noiseObservation
  simp only [hv, noiseData_shift hU, he, hi, noiseShift_reconstruct]

theorem noiseObservation_preserving {μ : Measure (WhiteNoiseConfig E)}
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (h : ∀ i, a i ^ 2 + b i ^ 2 = 1) :
    MeasurePreserving (noiseObservation U a b) (μ.prod (normalVector ι))
      (μ.prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let D := μ.map (noiseData U)
  let G := normalVector ι
  have hd : IsProbabilityMeasure D := by
    constructor
    rw [Measure.map_apply (measurable_noiseData U) MeasurableSet.univ,
      Set.preimage_univ, measure_univ]
  have hi : MeasurePreserving (fun ν => (noiseData U ν, noiseVector U ν)) μ (D.prod G) :=
    ⟨(measurable_noiseData U).prodMk (measurable_noiseVector U), noise_factor_law hμ hU⟩
  have ho : MeasurePreserving (fun z => noiseShift U z.1 z.2) (D.prod G) μ :=
    ⟨measurable_noiseShift U, by simpa only [Measure.map_id, id_eq, D, G] using noise_reconstruction_law hμ hU⟩
  have hs := measurePreserving_prodAssoc D G G
  exact (ho.prod (.id G)).comp ((MeasurePreserving.symm _ hs).comp
    (((MeasurePreserving.id D).prod (normalPair_preserving h)).comp
      (hs.comp (hi.prod (.id G)))))

end FPP3
