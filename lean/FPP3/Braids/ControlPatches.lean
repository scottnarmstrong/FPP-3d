module

public import FPP3.Braids.CompactPatches
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling finitely many continuous functions on disjoint patches
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology Function

namespace FPP3

variable {X I : Type*} [TopologicalSpace X] {n : ℕ} {S : Set X} {δ : ℝ}
variable {C : Set X} {J : Type*} [Fintype J] {φ : J → X → ℝ} {η : ℝ}


theorem finite_control_cover (hS : IsCompact S) (hs : S ⊆ interior C)
    (hφ : ∀ j, Continuous (φ j)) (hδ : 0 < δ) :
    ∃ (n : ℕ) (x : Fin n → X) (U : Fin n → Set X),
      S ⊆ ⋃ i, U i ∧ (∀ i, IsOpen (U i)) ∧ (∀ i, U i ⊆ C) ∧
        (∀ i j y, y ∈ U i → |φ j y - φ j (x i)| ≤ δ) := by
  let V := fun x => interior C ∩ ⋂ j, {y | |φ j y - φ j x| < δ}
  have ho (x) : IsOpen (V x) :=
    isOpen_interior.inter (isOpen_iInter_of_finite fun j =>
      isOpen_lt (((hφ j).sub continuous_const).abs) continuous_const)
  have he : S ⊆ ⋃ x, V x := by
    intro x hx
    refine mem_iUnion.mpr ⟨x,hs hx,mem_iInter.mpr fun j => ?_⟩
    simpa using hδ
  obtain ⟨F,hF⟩ := hS.elim_finite_subcover V ho he
  let e := Fintype.equivFin F
  let x := fun i => (e.symm i).val
  refine ⟨_,x,fun i => V (x i),?_,fun i => ho _,fun _ => inter_subset_left.trans interior_subset,?_⟩
  · intro y hy
    obtain ⟨p,hp,hy'⟩ := mem_iUnion₂.mp (hF hy)
    exact mem_iUnion.mpr ⟨e ⟨p,hp⟩,by simpa only [x,Equiv.symm_apply_apply] using hy'⟩
  · intro i j y hy
    exact (show |φ j y - φ j (x i)| < δ from mem_iInter.mp hy.2 j).le

theorem control_patches [PolishSpace X] [MeasurableSpace X] [BorelSpace X]
    {μ : Measure X} [IsFiniteMeasure μ] (hS : IsCompact S) (hs : S ⊆ interior C)
    (hφ : ∀ j, Continuous (φ j)) (hδ : 0 < δ) (hη : 0 < η) :
    ∃ (n : ℕ) (x : Fin n → X) (K V : Fin n → Set X), (∀ i, IsCompact (K i)) ∧
      (∀ i, IsOpen (V i)) ∧ (∀ i, K i ⊆ V i) ∧ (∀ i, V i ⊆ C) ∧
      Pairwise (Disjoint on V) ∧ (∀ i j y, y ∈ V i → |φ j y - φ j (x i)| ≤ δ) ∧
      μ.real (S \ ⋃ i, K i) ≤ η := by
  obtain ⟨n,x,U,hc,ho,hu,hv⟩ := finite_control_cover hS hs hφ hδ
  obtain ⟨K,hK,hk,hd,he⟩ := compact_patches (μ := μ) hS.measurableSet
    (fun i => (ho i).measurableSet) hc hη
  obtain ⟨V,hV,hkv,hvu,hd'⟩ := disjoint_open_patches (fun i => (hK i).isClosed) ho hk hd
  exact ⟨n,x,K,V,hK,hV,hkv,fun i => (hvu i).trans (hu i),hd',
    fun i j y hy => hv i j y (hvu _ hy),he⟩

end FPP3
