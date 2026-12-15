module

public import Mathlib.MeasureTheory.Measure.Prokhorov
public import Mathlib.MeasureTheory.Measure.RegularityCompacts
public import Mathlib.Order.Disjointed
public import Mathlib.Order.Filter.Bases.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint compact pieces covering most of a finite measure
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology Function

namespace FPP3

variable {X I : Type*} [TopologicalSpace X] {n : ℕ} {S : Set X} {δ : ℝ}


theorem disjoint_open_patches [NormalSpace X] [Finite I]
    {K U : I → Set X} (hK : ∀ i, IsClosed (K i)) (hU : ∀ i, IsOpen (U i))
    (h : ∀ i, K i ⊆ U i) (hd : Pairwise (Disjoint on K)) :
    ∃ V : I → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, K i ⊆ V i) ∧
      (∀ i, V i ⊆ U i) ∧ Pairwise (Disjoint on V) := by
  have he : Pairwise (Disjoint on fun i => 𝓝ˢ (K i)) :=
    fun i j hij => disjoint_nhdsSet_nhdsSet (hK i) (hK j) (hd hij)
  obtain ⟨W,hw,hd'⟩ := he.exists_mem_filter_of_disjoint
  refine ⟨fun i => interior (W i) ∩ U i,fun i => isOpen_interior.inter (hU i),
    fun i => subset_inter (subset_interior_iff_mem_nhdsSet.mpr (hw i)) (h i),
    fun _ => inter_subset_right,?_⟩
  exact fun _ _ hij => (hd' hij).mono (inter_subset_left.trans interior_subset)
    (inter_subset_left.trans interior_subset)

variable [PolishSpace X] [MeasurableSpace X] [BorelSpace X]
    {μ : Measure X} [IsFiniteMeasure μ]

theorem compact_patches (hS : MeasurableSet S) {U : Fin n → Set X}
    (hU : ∀ i, MeasurableSet (U i)) (hs : S ⊆ ⋃ i, U i) (hδ : 0 < δ) :
    ∃ K : Fin n → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, K i ⊆ U i) ∧
      Pairwise (Disjoint on K) ∧ μ.real (S \ ⋃ i, K i) ≤ δ := by
  let V := fun i => S ∩ U i
  have hm (i : Fin n) : MeasurableSet (disjointed V i) := by
    rw [disjointed_eq_inter_compl]
    exact (hS.inter (hU i)).inter (MeasurableSet.iInter fun j =>
      MeasurableSet.iInter fun _ => (hS.inter (hU j)).compl)
  have he : 0 < δ / ((n:ℝ)+1) := by positivity
  choose K hk hc hl using fun i => (hm i).exists_isCompact_sdiff_lt
    (measure_ne_top μ _) (ENNReal.ofReal_pos.mpr he).ne'
  refine ⟨K,hc,fun i => (hk i).trans ((disjointed_subset V i).trans inter_subset_right),
    fun i j hij => (disjoint_disjointed V hij).mono (hk i) (hk j),?_⟩
  let D := fun i => disjointed V i \ K i
  have hh (i : Fin n) : μ.real (D i) ≤ δ/((n:ℝ)+1) :=
    (ENNReal.toReal_mono ENNReal.ofReal_ne_top (hl i).le).trans_eq (ENNReal.toReal_ofReal he.le)
  have ht : S \ ⋃ i, K i ⊆ ⋃ i, D i := by
    rintro x ⟨hx,hx'⟩
    have hu : x ∈ ⋃ i, disjointed V i := by
      rw [iUnion_disjointed]
      obtain ⟨i,hi⟩ := mem_iUnion.mp (hs hx)
      exact mem_iUnion.mpr ⟨i,hx,hi⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp hu
    exact mem_iUnion.mpr ⟨i,hi,fun h => hx' (mem_iUnion.mpr ⟨i,h⟩)⟩
  have hr := Finset.sum_le_sum (s := Finset.univ) fun i _ => hh i
  simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin] at hr
  refine (measureReal_mono ht).trans ((measureReal_iUnion_fintype_le D).trans (hr.trans ?_))
  rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
  linarith only [hδ]

end FPP3
