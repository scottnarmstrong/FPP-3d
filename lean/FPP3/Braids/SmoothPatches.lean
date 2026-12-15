module

public import FPP3.Braids.ControlPatches
public import IsotropicVariance.Infra.WhiteNoiseProps.Cutoff
import Mathlib.Tactic.Linarith
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Smooth disjoint test functions with large compact cores
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {S C : Set E} {η δ : ℝ} {n : ℕ} {φ : J → 𝓓((⊤ : Opens E), ℝ)}


theorem smooth_core {K V : Set E} (hC : IsCompact C) (hk : IsCompact K)
    (hv : IsOpen V) (hkv : K ⊆ V) (hvc : V ⊆ C) :
    ∃ ψ : 𝓓((⊤ : Opens E), ℝ), (∀ y ∈ K, ψ y = 1) ∧
      (∀ y, ψ y ∈ Icc 0 1) ∧ tsupport ⇑ψ ⊆ V := by
  obtain ⟨U,hu,hku,huv⟩ := normal_exists_closure_subset hk.isClosed hv hkv
  obtain ⟨f,hf,hr,hs,he⟩ := exists_contDiff_support_eq_eq_one_iff
    (n := ⊤) hu hk.isClosed hku
  have ht : tsupport f ⊆ V := by
    rwa [tsupport,hs]
  let ψ : 𝓓((⊤ : Opens E), ℝ) :=
    { toFun := f
      contDiff' := hf
      hasCompactSupport' := hC.of_isClosed_subset (isClosed_tsupport f) (ht.trans hvc)
      tsupport_subset' := by simp }
  exact ⟨ψ,fun y hy => (he y).mp hy,fun y => hr ⟨y,rfl⟩,ht⟩

theorem smooth_patches [Fintype J] [MeasurableSpace E] [BorelSpace E]
    {μ : Measure E} [IsFiniteMeasure μ]
    (hC : IsCompact C) (hS : IsCompact S) (hs : S ⊆ interior C)
    (φ : J → 𝓓((⊤ : Opens E), ℝ)) (hδ : 0 < δ) (hη : 0 < η) :
    ∃ (n : ℕ) (x : Fin n → E) (K : Fin n → Set E) (ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)),
      (∀ i, IsCompact (K i)) ∧ (∀ i y, y ∈ K i → ψ i y = 1) ∧
      (∀ i y, ψ i y ∈ Icc 0 1) ∧ (∀ i, tsupport ⇑(ψ i) ⊆ C) ∧
      Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)) ∧
      (∀ i j y, ψ i y ≠ 0 → |φ j y - φ j (x i)| ≤ δ) ∧
      μ.real (S \ ⋃ i, K i) ≤ η := by
  obtain ⟨n,x,K,V,hK,hV,hkv,hvc,hd,hv,he⟩ := control_patches (μ := μ) hS hs
    (fun j => (φ j).continuous) hδ hη
  choose ψ hp hb ht using fun i => smooth_core hC (hK i) (hV i) (hkv i) (hvc i)
  refine ⟨n,x,K,ψ,hK,hp,hb,fun i => (ht i).trans (hvc i),
    fun i j hij => (hd hij).mono (ht i) (ht j),?_,he⟩
  exact fun i j y hy => hv i j y (ht i (subset_tsupport _ hy))

end FPP3
