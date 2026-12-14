module

public import FPP3.Prism.TestProjection
public import FPP3.Prism.Regional

/-!
# Coordinates and complementary noise

The complementary datum is a distribution on the same test space.
Reconstruction is pointwise and measurable on the whole product.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The chosen evaluations as a real vector. -/
noncomputable def noiseVector (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (ν : WhiteNoiseConfig E) : ι → ℝ := fun i => ν (U i)

theorem measurable_noiseVector (U : ι → 𝓓((⊤ : Opens E), ℝ)) :
    Measurable (noiseVector U) :=
  Measurable.of_eval fun i => Infra.Example.measurable_whiteNoise_eval (U i)

theorem regional_noiseVector {U : ι → 𝓓((⊤ : Opens E), ℝ)} {S : Set E}
    (hU : ∀ i, tsupport ⇑(U i) ⊆ S) :
    Measurable[regionInfo S] (noiseVector U) :=
  by
    let := regionInfo S
    exact Measurable.of_eval fun i => regionInfo_eval (hU i)

variable [MeasureSpace E] [BorelSpace E]
  [Fintype ι] {U : ι → 𝓓((⊤ : Opens E), ℝ)}

/-- Add a vector of smooth displacements. -/
noncomputable def noiseShift (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (ν : WhiteNoiseConfig E) (x : ι → ℝ) : WhiteNoiseConfig E :=
  ν + ∑ i, x i • noiseDisplacement (U i)

/-- The random distribution after removal of all the selected coordinates. -/
noncomputable def noiseData (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (ν : WhiteNoiseConfig E) : WhiteNoiseConfig E :=
  ν - ∑ i, ν (U i) • noiseDisplacement (U i)

theorem noiseShift_apply (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (ν : WhiteNoiseConfig E) (x : ι → ℝ) (φ : 𝓓((⊤ : Opens E), ℝ)) :
    noiseShift U ν x φ = ν φ + ∑ i, x i * noiseDisplacement (U i) φ := by
  change ν φ + (∑ i, x i • noiseDisplacement (U i)) φ = _
  rw [sum_apply]
  rfl

theorem noiseData_apply (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (ν : WhiteNoiseConfig E) (φ : 𝓓((⊤ : Opens E), ℝ)) :
    noiseData U ν φ = ν (orthogonalPart U φ) := by
  change ν φ - (∑ i, ν (U i) • noiseDisplacement (U i)) φ = _
  rw [sum_apply, orthogonalPart_apply]
  congr 1
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem noiseShift_reconstruct (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (ν : WhiteNoiseConfig E) : noiseShift U (noiseData U ν) (noiseVector U ν) = ν :=
  sub_add_cancel _ _

theorem noiseShift_add (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (ν : WhiteNoiseConfig E) (x y : ι → ℝ) :
    noiseShift U (noiseShift U ν x) y = noiseShift U ν (x + y) := by
  simp only [noiseShift, Pi.add_apply, add_smul, Finset.sum_add_distrib, add_assoc]

variable [IsLocallyFiniteMeasure (volume : Measure E)]

theorem noiseData_shift (hU : OrthoTests U) (ν : WhiteNoiseConfig E) (x : ι → ℝ) :
    noiseData U (noiseShift U ν x) = noiseData U ν := by
  ext φ
  rw [noiseData_apply, noiseData_apply, noiseShift_apply]
  simp only [orthogonalPart_orthogonal hU, mul_zero, Finset.sum_const_zero, add_zero]

theorem noiseVector_shift (hU : OrthoTests U) (ν : WhiteNoiseConfig E) (x : ι → ℝ) :
    noiseVector U (noiseShift U ν x) = noiseVector U ν + x := by
  funext i
  rw [Pi.add_apply, noiseVector, noiseVector, noiseShift_apply, Finset.sum_eq_single i,
    orthoTests_diag hU, mul_one]
  · exact fun j _ h => by rw [orthoTests_off_diag hU h, mul_zero]
  · simp

theorem noiseVector_data (hU : OrthoTests U) (ν : WhiteNoiseConfig E) :
    noiseVector U (noiseData U ν) = 0 := by
  have h := noiseVector_shift hU (noiseData U ν) (noiseVector U ν)
  rw [noiseShift_reconstruct] at h
  exact add_right_cancel (h.symm.trans (zero_add _).symm)

omit [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem measurable_noiseData (U : ι → 𝓓((⊤ : Opens E), ℝ)) :
    Measurable (noiseData U) := by
  apply measurable_of_evaluations
  intro φ
  simp_rw [noiseData_apply]
  exact Infra.Example.measurable_whiteNoise_eval _

omit [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem measurable_noiseShift (U : ι → 𝓓((⊤ : Opens E), ℝ)) :
    Measurable (fun z : WhiteNoiseConfig E × (ι → ℝ) => noiseShift U z.1 z.2) := by
  apply measurable_of_evaluations
  intro φ
  simp_rw [noiseShift_apply]
  exact ((Infra.Example.measurable_whiteNoise_eval φ).comp measurable_fst).add
    (Finset.measurable_sum _ fun i _ => ((measurable_pi_apply i).comp measurable_snd).mul_const _)

end FPP3
