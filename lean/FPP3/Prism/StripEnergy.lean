module

public import FPP3.Prism.PrefixGradient
import Mathlib.Tactic.Linarith

/-!
# Pairing a displacement with a strip derivative

Sums of squares use ordinary real functions on the finite coordinate
set. The Euclidean length is written explicitly as a square root.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

noncomputable def stripEnergy (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b c D r : ℝ) : ℝ :=
  (5 * coneSlope c * r) * (D ^ 2 * ((2 * b * 2 + 1) / a) * ∫ y, f y ^ 2)

theorem stripEnergy_nonneg (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (D : ℝ) {a b c r : ℝ}
    (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c) (hr : 0 ≤ r) : 0 ≤ stripEnergy f a b c D r := by
  have hi : 0 ≤ ∫ y, f y ^ 2 := integral_nonneg fun _ => sq_nonneg _
  have hl : 0 ≤ coneSlope c := by linarith only [coneSlope_lower hc]
  unfold stripEnergy
  positivity

variable {ι : Type*} [Fintype ι] {g v : ι → ℝ} {S : Finset ι} {K p : ℝ}

theorem supported_pair_bound (hv : ∀ i ∉ S, v i = 0)
    (hg : ∑ i ∈ S, g i ^ 2 ≤ K) :
    |∑ i, v i * g i| ≤ √K * √(∑ i, v i ^ 2) := by
  have hn : 0 ≤ K := (Finset.sum_nonneg fun _ _ => sq_nonneg _).trans hg
  have he : ∑ i ∈ S, v i * g i = ∑ i, v i * g i :=
    Finset.sum_subset (Finset.subset_univ S) (fun i _ h => by rw [hv i h,zero_mul])
  have he' : ∑ i ∈ S, v i ^ 2 = ∑ i, v i ^ 2 :=
    Finset.sum_subset (Finset.subset_univ S) (fun i _ h => by simp [hv i h])
  rw [← he, ← he', mul_comm, ← sqrt_mul (Finset.sum_nonneg fun _ _ => sq_nonneg _)]
  rw [← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt ((Finset.sum_mul_sq_le_sq_mul_sq _ _ _).trans
    (mul_le_mul_of_nonneg_left hg (Finset.sum_nonneg fun _ _ => sq_nonneg _)))

theorem coordinate_le_sqrt (hv : ∑ i, v i ^ 2 ≤ p) (i : ι) : |v i| ≤ √p := by
  rw [← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt ((Finset.single_le_sum (f := fun i => v i ^ 2)
    (fun _ _ => sq_nonneg _) (Finset.mem_univ i)).trans hv)

end FPP3
