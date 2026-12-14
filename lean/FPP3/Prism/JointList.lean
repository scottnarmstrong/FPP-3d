module

public import FPP3.Prism.Collision
import Mathlib.Tactic.Linarith

/-!
# Small joint lists from small lists in the fibers
-/

public section

open MeasureTheory Set

namespace FPP3

theorem joint_list {Ω ι κ : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {G : Set Ω} {D : Ω → ι × κ} {m : ℕ} {p : ℝ}
    (S : Finset ι) (h : ∀ i, ∃ U : Finset κ, U.card ≤ m ∧
      P.real {ω ∈ G ∩ {ω | (D ω).1 = i} | (D ω).2 ∉ U} ≤ p) :
    ∃ R : Finset (ι × κ), R.card ≤ S.card * m ∧
      P.real {ω ∈ G | D ω ∉ R} ≤ P.real {ω ∈ G | (D ω).1 ∉ S} + S.card * p := by
  classical
  choose U hU hP using h
  let R := S.biUnion fun i => (U i).image (Prod.mk i)
  let A (i) := {ω ∈ G ∩ {ω | (D ω).1 = i} | (D ω).2 ∉ U i}
  refine ⟨R, Finset.card_biUnion_le.trans ?_, ?_⟩
  · have hh := Finset.sum_le_sum (s := S)
      (fun i _ => (Finset.card_image_le (s := U i) (f := Prod.mk i)).trans (hU i))
    simpa using hh
  have hh : {ω ∈ G | D ω ∉ R} ⊆ {ω ∈ G | (D ω).1 ∉ S} ∪ ⋃ i ∈ S, A i := by
    intro ω hω
    by_cases hS : (D ω).1 ∈ S
    · refine Or.inr (mem_iUnion₂.mpr ⟨(D ω).1, hS, ⟨hω.1, rfl⟩, ?_⟩)
      exact fun ha => hω.2 (Finset.mem_biUnion.mpr ⟨(D ω).1, hS,
        Finset.mem_image.mpr ⟨(D ω).2, ha, rfl⟩⟩)
    exact Or.inl ⟨hω.1, hS⟩
  refine (measureReal_mono hh).trans ((measureReal_union_le _ _).trans
    (add_le_add le_rfl ((measureReal_biUnion_finset_le S A).trans ?_)))
  simpa [A] using Finset.sum_le_sum (s := S) (fun i _ => hP i)

end FPP3
