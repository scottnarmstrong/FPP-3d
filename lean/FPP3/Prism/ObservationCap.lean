module

public import FPP3.Prism.Collision
import Mathlib.Tactic.Linarith

/-!
# Simultaneously capping two observations

Removing a large conditional atom costs at most its collision energy
divided by the cap. A bound for the retained mass continues to hold
for a smaller conditioning field or a smaller retained event.
-/

public section

open MeasureTheory Filter Set

namespace FPP3

variable {Ω ι : Type*} {m l r : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {E F : Set Ω} {α : ℝ}

theorem eventMass_cap_mono (hl : l ≤ m) (hm : m ≤ mΩ)
    (hF : MeasurableSet F) (hE : MeasurableSet E) (h : F ⊆ E)
    (hcap : ∀ᵐ ω ∂P, eventMass P m E ω ≤ α) : ∀ᵐ ω ∂P, eventMass P l F ω ≤ α := by
  have hh : P[eventMass P m E | l] ≤ᵐ[P] P[fun _ => α | l] :=
    condExp_mono integrable_condExp (integrable_const _) hcap
  rw [condExp_const (hl.trans hm)] at hh
  have ht : P[eventMass P m E | l] =ᵐ[P] eventMass P l E := condExp_condExp_of_le hl hm
  exact (eventMass_mono hF hE h).trans (ht.symm.le.trans hh)

variable [Fintype ι] {D : Ω → ι}

theorem observation_cap (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hα : 0 < α) :
    ∃ F : Set Ω, MeasurableSet F ∧ P.real Fᶜ ≤ collisionEnergy P m D univ / α ∧
      ∀ i, ∀ᵐ ω ∂P, symbolMass P m D F i ω ≤ α := by
  obtain ⟨F, hF, _, hh, hcap⟩ := exists_capped_event (P := P) hα hm hd MeasurableSet.univ
  rw [sdiff_eq, univ_inter] at hh
  refine ⟨F, hF, hh, fun i => eventMass_le_of_le_on hα.le hm (hF.inter (hd i)) ?_⟩
  filter_upwards [hcap] with ω hω
  intro hi
  have hn := hω hi.1
  rw [show D ω = i from hi.2] at hn
  exact hn

theorem two_observation_cap (hl : l ≤ mΩ) (hr : r ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hE : MeasurableSet E) (hα : 0 < α) :
    ∃ F : Set Ω, MeasurableSet F ∧ F ⊆ E ∧
      P.real Fᶜ ≤ P.real Eᶜ + (collisionEnergy P l D univ + collisionEnergy P r D univ) / α ∧
      (∀ i, ∀ᵐ ω ∂P, symbolMass P l D F i ω ≤ α) ∧
      ∀ i, ∀ᵐ ω ∂P, symbolMass P r D F i ω ≤ α := by
  obtain ⟨L, hL, hpl, hcl⟩ := observation_cap (P := P) hl hd hα
  obtain ⟨R, hR, hpr, hcr⟩ := observation_cap (P := P) hr hd hα
  let F := E ∩ (L ∩ R)
  have hF : MeasurableSet F := hE.inter (hL.inter hR)
  refine ⟨F, hF, inter_subset_left, ?_, ?_, ?_⟩
  · unfold F
    rw [compl_inter, compl_inter, add_div]
    exact (measureReal_union_le _ _).trans (add_le_add le_rfl
      ((measureReal_union_le _ _).trans (add_le_add hpl hpr)))
  · intro i
    exact (eventMass_mono (hF.inter (hd i)) (hL.inter (hd i))
      (fun _ hw => ⟨hw.1.2.1, hw.2⟩)).trans (hcl i)
  intro i
  exact (eventMass_mono (hF.inter (hd i)) (hR.inter (hd i))
    (fun _ hw => ⟨hw.1.2.2, hw.2⟩)).trans (hcr i)

end FPP3
