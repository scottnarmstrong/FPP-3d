module

public import FPP3.Braids.FiniteLabelCoupling
public import FPP3.Braids.OrderedObservation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Enforcing finitely many lower half-space comparisons
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E ι : Type*} [MeasurableSpace E]
    {P Q : Measure E} {G : E → ι → ℝ} {S : Set E}

noncomputable def lowerLabels (G : E → ι → ℝ) (T : Finset (ι × ℚ)) (x : E) : Finset T :=
  Finset.univ.filter (fun i : T => G x i.val.1 ≤ (i.val.2:ℝ))

omit [MeasurableSpace E] in
theorem mem_lowerLabels (G : E → ι → ℝ) (T : Finset (ι × ℚ)) (x : E) (i : T) :
    i ∈ lowerLabels G T x ↔ G x i.val.1 ≤ (i.val.2:ℝ) := by
  simp [lowerLabels]

omit [MeasurableSpace E] in
theorem lowerLabels_mono (T : Finset (ι × ℚ)) {x y : E} (h : G x ≤ G y) :
    lowerLabels G T y ⊆ lowerLabels G T x :=
  fun i hi => (mem_lowerLabels _ _ _ _).mpr
    ((h i.val.1).trans ((mem_lowerLabels _ _ _ _).mp hi))

theorem lowerLabels_measurable (hG : Measurable G) (T : Finset (ι × ℚ)) (s : Finset T) :
    MeasurableSet {x | lowerLabels G T x = s} := by
  have he : {x | lowerLabels G T x = s} =
      ⋂ i : T, {x | G x i.val.1 ≤ (i.val.2:ℝ) ↔ i ∈ s} := by
    ext x
    simp only [mem_ofPred_eq,mem_iInter,Finset.ext_iff,mem_lowerLabels]
  rw [he]
  refine MeasurableSet.iInter fun i => ?_
  have hm := measurableSet_le ((measurable_pi_apply i.val.1).comp hG)
    (measurable_const (a := (i.val.2:ℝ)))
  by_cases hi : i ∈ s
  · simpa only [hi,iff_true,Function.comp_apply] using hm
  · simp only [hi,iff_false]
    exact hm.compl

theorem lowerLabels_union (hG : Measurable G) (T : Finset (ι × ℚ)) (s : Finset (Finset T)) :
    MeasurableSet {x | lowerLabels G T x ∈ s} := by
  have he : {x | lowerLabels G T x ∈ s} =
      ⋃ i ∈ s, {x | lowerLabels G T x = i} := by ext; simp
  rw [he]
  exact s.measurableSet_biUnion (fun i _ => lowerLabels_measurable hG T i)

theorem threshold_coupling [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    (hG : Measurable G) (h : ∀ A, MeasurableSet A → LowerObservation G A → P.real A ≤ Q.real A)
    (T : Finset (ι × ℚ)) :
    ∃ R : ProbabilityMeasure (E × E), MeasurePreserving Prod.fst (R : Measure (E × E)) P ∧
      MeasurePreserving Prod.snd (R : Measure (E × E)) Q ∧
      ∀ᵐ z ∂(R : Measure (E × E)), ∀ i ∈ T,
        G z.1 i.1 ≤ (i.2:ℝ) → G z.2 i.1 ≤ (i.2:ℝ) := by
  classical
  let L := lowerLabels G T
  let N := fun i : Finset T => Finset.univ.filter (fun j : Finset T => i ⊆ j)
  have he (S : Finset (Finset T)) : P.real {x | L x ∈ S} ≤ Q.real {x | L x ∈ S.biUnion N} := by
    refine le_trans (measureReal_mono ?_) (h _ (lowerLabels_union hG T (S.biUnion N)) ?_)
    · exact fun x hx => Finset.mem_biUnion.mpr ⟨L x,hx,
        Finset.mem_filter.mpr ⟨Finset.mem_univ _,Finset.Subset.refl _⟩⟩
    · intro x y hxy hy
      obtain ⟨i,hi,hy'⟩ := Finset.mem_biUnion.mp hy
      exact Finset.mem_biUnion.mpr ⟨i,hi,Finset.mem_filter.mpr
        ⟨Finset.mem_univ _,(Finset.mem_filter.mp hy').2.trans (lowerLabels_mono T hxy)⟩⟩
  obtain ⟨R,hf,hs,hr⟩ := finite_label_coupling (A := L) (B := L) (N := N)
    (lowerLabels_measurable hG T) (lowerLabels_measurable hG T) he
  refine ⟨R,hf,hs,?_⟩
  filter_upwards [hr] with z hz
  intro i hi hx
  exact (mem_lowerLabels G T z.2 ⟨i,hi⟩).mp
    ((Finset.mem_filter.mp hz).2 ((mem_lowerLabels G T z.1 ⟨i,hi⟩).mpr hx))

end FPP3
