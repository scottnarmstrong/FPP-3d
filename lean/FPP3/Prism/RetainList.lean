module

public import FPP3.Prism.ArrivalList
public import FPP3.Prism.ObservationCap

/-!
# Restricting to a likely list while preserving conditional caps
-/

public section

open MeasureTheory IsotropicVariance Set

namespace FPP3

theorem crossingInfo_mono {v w : ℝ} (τ t : ℝ) (hv : v ≤ w) :
    crossingInfo τ t v ≤ crossingInfo τ t w :=
  regionInfo_mono (planePast_mono (add_le_add le_rfl hv))

theorem retain_list {Ω ι : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F : Set Ω} {D : Ω → ι} (hF : MeasurableSet F)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (R : Finset ι) :
    ∃ E : Set Ω, MeasurableSet E ∧ E ⊆ F ∧ (∀ ω ∈ E, D ω ∈ R) ∧
      P.real Eᶜ ≤ P.real Fᶜ + P.real {ω ∈ F | D ω ∉ R} := by
  let E := F ∩ {ω | D ω ∈ R}
  have hm : MeasurableSet E := by
    have hh : {ω | D ω ∈ R} = ⋃ i ∈ R, {ω | D ω = i} := by
      ext ω
      simp
    unfold E
    rw [hh]
    exact hF.inter (MeasurableSet.biUnion R.countable_toSet (fun i _ => hd i))
  refine ⟨E, hm, inter_subset_left, (fun _ hw => hw.2), ?_⟩
  refine (measureReal_mono ?_).trans (measureReal_union_le _ _)
  intro ω hω
  by_cases hw : ω ∈ F
  · exact Or.inr ⟨hw, fun h => hω ⟨hw, h⟩⟩
  exact Or.inl hw

end FPP3
