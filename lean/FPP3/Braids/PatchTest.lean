module

public import FPP3.Braids.SmoothPatches
public import IsotropicVariance.Infra.WhiteNoiseProps.PartitionApprox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximating a smooth function by sampling at patch centers
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {S C : Set E} {η δ : ℝ} {n : ℕ} {φ : J → 𝓓((⊤ : Opens E), ℝ)}
variable {x : Fin n → E} {ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)} {f : 𝓓((⊤ : Opens E), ℝ)}
    {i : Fin n} {y : E} {B : ℝ} {K : Fin n → Set E}


noncomputable def patchTest (x : Fin n → E) (ψ : Fin n → 𝓓((⊤ : Opens E), ℝ))
    (f : 𝓓((⊤ : Opens E), ℝ)) : 𝓓((⊤ : Opens E), ℝ) :=
  ∑ i, f (x i) • ψ i

theorem patchTest_apply (x : Fin n → E) (ψ : Fin n → 𝓓((⊤ : Opens E), ℝ))
    (f : 𝓓((⊤ : Opens E), ℝ)) (y : E) :
    patchTest x ψ f y = ∑ i, f (x i) * ψ i y := by
  rw [patchTest,IsotropicVariance.Infra.WhiteNoiseProps.test_sum_apply]
  rfl

theorem patchTest_single (hd : Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)))
    (x : Fin n → E) (f : 𝓓((⊤ : Opens E), ℝ)) (hi : ψ i y ≠ 0) :
    patchTest x ψ f y = f (x i) * ψ i y := by
  rw [patchTest_apply]
  refine Finset.sum_eq_single i ?_ (by simp)
  intro k _ hki
  have hk : ψ k y = 0 := by
    by_contra hn
    exact disjoint_left.mp (hd hki) (subset_tsupport _ hn) (subset_tsupport _ hi)
  rw [hk,mul_zero]

theorem patchTest_zero (h : ∀ i, ψ i y = 0) (x : Fin n → E)
    (f : 𝓓((⊤ : Opens E), ℝ)) : patchTest x ψ f y = 0 := by
  simp [patchTest_apply,h]

theorem patchTest_bound (hd : Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)))
    (hb : ∀ i y, ψ i y ∈ Icc 0 1) (hB : 0 ≤ B)
    (hf : ∀ z, |f z| ≤ B) (x : Fin n → E) (y : E) :
    |patchTest x ψ f y| ≤ B := by
  by_cases hh : ∃ i, ψ i y ≠ 0
  · obtain ⟨i,hi⟩ := hh
    rw [patchTest_single hd x f hi,abs_mul,abs_of_nonneg (hb i y).1]
    exact (mul_le_of_le_one_right (abs_nonneg _) (hb i y).2).trans (hf _)
  · push Not at hh
    rwa [patchTest_zero hh,abs_zero]

theorem patchTest_error (hd : Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)))
    (hb : ∀ i y, ψ i y ∈ Icc 0 1) (hf : tsupport ⇑f ⊆ S) (hδ : 0 ≤ δ)
    (hk : ∀ i y, y ∈ K i → ψ i y = 1) (hv : ∀ i y, ψ i y ≠ 0 → |f y - f (x i)| ≤ δ)
    (hy : y ∉ S \ ⋃ i, K i) :
    |patchTest x ψ f y - f y| ≤ δ := by
  by_cases h : y ∈ S
  · obtain ⟨i,hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, K i from
      Classical.byContradiction fun hn => hy ⟨h,hn⟩)
    have he := hk i y hi
    have hh : ψ i y ≠ 0 := he.symm ▸ one_ne_zero
    rw [patchTest_single hd x f hh,he,mul_one,abs_sub_comm]
    exact hv i y hh
  · have he : f y = 0 := by
      by_contra hn
      exact h (hf (subset_tsupport _ hn))
    rw [he,sub_zero]
    by_cases hh : ∃ i, ψ i y ≠ 0
    · obtain ⟨i,hi⟩ := hh
      have hh' := hv i y hi
      rw [he,zero_sub,abs_neg] at hh'
      rw [patchTest_single hd x f hi,abs_mul,abs_of_nonneg (hb i y).1]
      exact (mul_le_of_le_one_right (abs_nonneg _) (hb i y).2).trans hh'
    · push Not at hh
      rwa [patchTest_zero hh,abs_zero]

end FPP3
