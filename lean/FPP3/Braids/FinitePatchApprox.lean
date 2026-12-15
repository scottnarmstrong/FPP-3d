module

public import FPP3.Braids.PatchTest
public import FPP3.Braids.PatchIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous square-integral approximation by disjoint smooth tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {S C : Set E} {η δ : ℝ} {n : ℕ} {φ : J → 𝓓((⊤ : Opens E), ℝ)}
variable {ε B : ℝ}


omit [FiniteDimensional ℝ E] in
theorem finite_test_support [Fintype J] (φ : J → 𝓓((⊤ : Opens E), ℝ)) :
    ∃ (S : Set E) (B : ℝ), IsCompact S ∧ 0 ≤ B ∧
      (∀ j, tsupport ⇑(φ j) ⊆ S) ∧ (∀ j y, |φ j y| ≤ B) := by
  let S := ⋃ j, tsupport ⇑(φ j)
  have hc : IsCompact S := isCompact_iUnion (fun j => (φ j).hasCompactSupport)
  have hh (j : J) : tsupport ⇑(φ j) ⊆ S := subset_iUnion (fun k => tsupport ⇑(φ k)) j
  obtain ⟨B,hB⟩ := (isCompact_iUnion (fun j => hc.image (φ j).continuous.abs)).bddAbove
  refine ⟨S,max 0 B,hc,le_max_left _ _,hh,?_⟩
  intro j y
  by_cases hy : φ j y = 0
  · rw [hy,abs_zero]
    exact le_max_left _ _
  · exact (hB (mem_iUnion.mpr ⟨j,y,hh j (subset_tsupport _ hy),rfl⟩)).trans (le_max_right _ _)

variable [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]

omit [FiniteDimensional ℝ E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem patch_integral_restrict {x : Fin n → E} {ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)}
    {f : 𝓓((⊤ : Opens E), ℝ)} (hf : tsupport ⇑f ⊆ C)
    (ht : ∀ i, tsupport ⇑(ψ i) ⊆ C) :
    (∫ y, (patchTest x ψ f y - f y)^2) =
      ∫ y in C, (patchTest x ψ f y - f y)^2 := by
  symm
  apply setIntegral_eq_integral_of_forall_compl_eq_zero
  intro y hy
  have he : f y = 0 := by
    by_contra hn
    exact hy (hf (subset_tsupport _ hn))
  have he' : ∀ i, ψ i y = 0 := by
    intro i
    by_contra hn
    exact hy (ht i (subset_tsupport _ hn))
  rw [patchTest_zero he',he,sub_zero,zero_pow (by decide : 2 ≠ 0)]

theorem finite_patch_approx [Fintype J] (φ : J → 𝓓((⊤ : Opens E), ℝ)) (hε : 0 < ε) :
    ∃ (n : ℕ) (x : Fin n → E) (ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)),
      Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)) ∧
      ∀ j, (∫ y, (patchTest x ψ (φ j) y - φ j y)^2) ≤ ε := by
  obtain ⟨S,B,hS,hB,hs,hb⟩ := finite_test_support φ
  obtain ⟨C,hC,hsc⟩ := exists_compact_superset hS
  let μ : Measure E := volume.restrict C
  let : IsFiniteMeasure μ := isFiniteMeasure_restrict.mpr hC.measure_lt_top.ne
  obtain ⟨δ,η,hδ,hη,hh⟩ := square_error_tolerance μ (B+B) hε
  obtain ⟨n,x,K,ψ,hK,hk,hb',ht,hd,hv,he⟩ :=
    smooth_patches (μ := μ) hC hS hsc φ hδ hη
  refine ⟨n,x,ψ,hd,?_⟩
  intro j
  rw [patch_integral_restrict ((hs j).trans (hsc.trans interior_subset)) ht]
  refine le_trans ?_ (hh _ he)
  apply square_error (hS.measurableSet.diff (MeasurableSet.iUnion fun i => (hK i).measurableSet))
  · intro y
    exact (abs_sub _ _).trans (add_le_add (patchTest_bound hd hb' hB (hb j) x y) (hb j y))
  · intro y hy
    exact patchTest_error hd hb' (hs j) hδ.le hk (fun i => hv i j) hy

end FPP3
