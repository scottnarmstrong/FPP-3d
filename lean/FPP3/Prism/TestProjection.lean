module

public import FPP3.Prism.CameronMartin

/-!
# Orthogonal projection onto finitely many test functions

Pair a test with the distribution given by another test to avoid
choosing representatives of spatial L² functions. Both projections
below act on the original test space.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasureSpace E]

/-- Pairwise orthogonal tests normalized in spatial L². -/
def OrthoTests (U : ι → 𝓓((⊤ : Opens E), ℝ)) : Prop :=
  (∀ i, (∫ x, U i x ^ 2) = 1) ∧ (∀ i j, i ≠ j → (∫ x, U i x * U j x) = 0)

variable [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  [Fintype ι] {U : ι → 𝓓((⊤ : Opens E), ℝ)}

/-- The test vector remaining after projection off the given family. -/
noncomputable def orthogonalPart (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (φ : 𝓓((⊤ : Opens E), ℝ)) : 𝓓((⊤ : Opens E), ℝ) :=
  φ - ∑ i, noiseDisplacement (U i) φ • U i

omit [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem orthogonalPart_apply (U : ι → 𝓓((⊤ : Opens E), ℝ))
    (φ : 𝓓((⊤ : Opens E), ℝ)) (ν : WhiteNoiseConfig E) :
    ν (orthogonalPart U φ) = ν φ - ∑ i, noiseDisplacement (U i) φ * ν (U i) := by
  simp only [orthogonalPart, map_sub, map_sum, map_smul, smul_eq_mul]

omit [Fintype ι] in
theorem noiseDisplacement_comm (φ ψ : 𝓓((⊤ : Opens E), ℝ)) :
    noiseDisplacement φ ψ = noiseDisplacement ψ φ := by
  simp only [noiseDisplacement_apply, mul_comm]

omit [Fintype ι] in
theorem orthoTests_diag (hU : OrthoTests U) (i : ι) :
    noiseDisplacement (U i) (U i) = 1 := by
  rw [noiseDisplacement_apply]
  simpa only [sq] using hU.1 i

omit [Fintype ι] in
theorem orthoTests_off_diag (hU : OrthoTests U) {i j : ι} (h : i ≠ j) :
    noiseDisplacement (U i) (U j) = 0 := by
  rw [noiseDisplacement_apply]
  exact hU.2 _ _ h.symm

theorem orthogonalPart_orthogonal (hU : OrthoTests U) (φ : 𝓓((⊤ : Opens E), ℝ)) (i : ι) :
    noiseDisplacement (U i) (orthogonalPart U φ) = 0 := by
  rw [orthogonalPart_apply, Finset.sum_eq_single i, orthoTests_diag hU, mul_one, sub_self]
  · exact fun j _ h => by rw [orthoTests_off_diag hU h.symm, mul_zero]
  · simp

theorem test_bessel (hU : OrthoTests U) (φ : 𝓓((⊤ : Opens E), ℝ)) :
    ∑ i, (noiseDisplacement (U i) φ) ^ 2 ≤ ∫ x, φ x ^ 2 := by
  have hp : 0 ≤ noiseDisplacement (orthogonalPart U φ) (orthogonalPart U φ) := by
    rw [noiseDisplacement_apply]
    exact integral_nonneg fun _ => mul_self_nonneg _
  rw [orthogonalPart_apply, Finset.sum_eq_zero (fun i _ => by
    rw [noiseDisplacement_comm _ (U i), orthogonalPart_orthogonal hU, mul_zero]),
    sub_zero, noiseDisplacement_comm, orthogonalPart_apply] at hp
  have h (i : ι) : noiseDisplacement (U i) φ * noiseDisplacement φ (U i) =
      (noiseDisplacement (U i) φ) ^ 2 := by
    rw [noiseDisplacement_comm φ, sq]
  simp_rw [h, noiseDisplacement_apply φ φ, ← pow_two] at hp
  exact sub_nonneg.mp hp

end FPP3
