module

public import FPP3.Prism.Coordinates
import Mathlib.Probability.Distributions.Gaussian.IsGaussianProcess.Independence
import Mathlib.Probability.Distributions.Gaussian.HasGaussianLaw.Independence

/-!
# Exact product factorization of the medium

The evaluation vector is standard Gaussian. Every test evaluation on
the complementary distribution is jointly Gaussian with the vector
and has zero covariance with it. Joint independence extends to the
entire sigma field on distributions.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {W : Ω → WhiteNoiseConfig E}
  [Fintype ι] {U : ι → 𝓓((⊤ : Opens E), ℝ)}

/-- Standard Gaussian coordinates indexed by a finite type. -/
noncomputable def normalVector (ι : Type*) [Fintype ι] : Measure (ι → ℝ) :=
  Measure.pi (fun _ => gaussianReal 0 1)

instance normalVector_probability : IsProbabilityMeasure (normalVector ι) := by
  unfold normalVector
  infer_instance

theorem noiseVector_law (hW : IsWhiteNoise W P) (hU : OrthoTests U) :
    P.map (fun ω => noiseVector U (W ω)) = normalVector ι := by
  have hi : iIndepFun (fun i ω => W ω (U i)) P :=
    (hasGaussianLaw_family hW U).iIndepFun_of_covariance_eq_zero
      fun i j h => (covariance_eval hW (U i) (U j)).trans (hU.2 _ _ h)
  unfold noiseVector normalVector
  rw [hi.map_fun_eq_pi_map (fun i => (measurable_eval hW (U i)).aemeasurable)]
  congr 1
  funext i
  rw [(hW.2 (U i)).map_eq, hU.1, Real.toNNReal_one]

theorem noiseData_indep_noiseVector (hW : IsWhiteNoise W P) (hU : OrthoTests U) :
    IndepFun (fun ω => noiseData U (W ω)) (fun ω => noiseVector U (W ω)) P := by
  let X := fun φ ω => W ω (orthogonalPart U φ)
  let Y := fun i ω => W ω (U i)
  have hg : IsGaussianProcess (Sum.elim X Y) P := by
    have he : Sum.elim X Y =
        (fun φ ω => W ω φ) ∘ Sum.elim (orthogonalPart U) U := by
      funext a
      cases a <;> rfl
    rw [he]
    exact (isGaussianProcess hW).comp_right _
  have hi := hg.indepFun_of_covariance_eq_zero
    (fun φ => (measurable_eval hW (orthogonalPart U φ)).aemeasurable)
    (fun i => (measurable_eval hW (U i)).aemeasurable) (fun φ i => by
      rw [covariance_eval hW (orthogonalPart U φ) (U i), ← noiseDisplacement_apply,
        orthogonalPart_orthogonal hU])
  rw [IndepFun_iff_Indep] at hi ⊢
  simpa only [WhiteNoiseConfig.instMeasurableSpace, MeasurableSpace.pi,
    MeasurableSpace.comap_iSup, MeasurableSpace.comap_comp, Function.comp_def,
    noiseData_apply, noiseVector, X, Y] using hi

theorem noise_factor_law (hW : IsWhiteNoise W P) (hU : OrthoTests U) :
    P.map (fun ω => (noiseData U (W ω), noiseVector U (W ω))) =
      (P.map (fun ω => noiseData U (W ω))).prod (normalVector ι) := by
  let : IsProbabilityMeasure P := isProbabilityMeasure hW
  have h := (noiseData_indep_noiseVector hW hU).map_prod_eq_prod_map_map
    ((measurable_noiseData U).comp hW.1).aemeasurable
    ((measurable_noiseVector U).comp hW.1).aemeasurable
  simpa only [Function.comp_def, noiseVector_law hW hU] using h

theorem noise_reconstruction_law (hW : IsWhiteNoise W P) (hU : OrthoTests U) :
    ((P.map (fun ω => noiseData U (W ω))).prod (normalVector ι)).map
      (fun z => noiseShift U z.1 z.2) = P.map W := by
  have hm : Measurable (fun ω => (noiseData U (W ω), noiseVector U (W ω))) :=
    ((measurable_noiseData U).comp hW.1).prodMk ((measurable_noiseVector U).comp hW.1)
  rw [← noise_factor_law hW hU, Measure.map_map (measurable_noiseShift U) hm]
  simp only [Function.comp_def, noiseShift_reconstruct]

end FPP3
