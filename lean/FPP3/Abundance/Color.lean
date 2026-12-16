module

public import FPP3.Abundance.Frequency
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a separated color class

Pick the class with the greatest total weight. Within one class the events
of claiming the same step are disjoint, so their probabilities add.
-/

public section

open MeasureTheory Set

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M W : ℕ} {R S : ℝ} {g : SlotGrid} {Z : Finset BraidSpace}

theorem MarkGrid.select_color (A : MarkGrid W R) (he : g.W = (W : ℚ))
    (t : ∀ z, SlotTag g z) (v : Fin M → BraidSpace → ℝ) :
    ∃ Z : Finset BraidSpace, Z ⊆ A.centers ∧ ∃ m : SlotMarking g Z, (∀ z : ↥Z, m.tag z = t z) ∧
      (∑ i, ∑ z ∈ A.centers, v i z) ≤ (8 * (W : ℝ)) ^ 2 * ∑ i, ∑ z ∈ Z, v i z := by
  let C := Fin (8 * W) × Fin (8 * W)
  let Z (c : C) := A.centers.filter fun z => A.color z = c
  let F (c : C) := ∑ i, ∑ z ∈ Z c, v i z
  have hn : (Finset.univ : Finset C).Nonempty := ⟨A.color 0, Finset.mem_univ _⟩
  obtain ⟨c, _, hc⟩ := Finset.univ.exists_max_image F hn
  have hs : Z c ⊆ A.centers := Finset.filter_subset _ _
  have ha (z z' : ↥(Z c)) (hne : z ≠ z') :
      2 * (g.W : ℝ) ≤ dist (z : BraidSpace) z' := by
    obtain ⟨hz, h⟩ := Finset.mem_filter.mp z.property
    obtain ⟨hz', h'⟩ := Finset.mem_filter.mp z'.property
    rw [he, Rat.cast_natCast]
    exact A.separated hz hz' (fun hh => hne (Subtype.ext hh)) (h.trans h'.symm)
  refine ⟨Z c, hs, ⟨fun z => t z, ha⟩, fun _ => rfl, ?_⟩
  have heq : ∑ b, F b = ∑ i, ∑ z ∈ A.centers, v i z := by
    unfold F
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_fiberwise A.centers A.color (v i)
  rw [← heq]
  refine (Finset.sum_le_card_nsmul _ _ (F c) hc).trans_eq ?_
  rw [Finset.card_univ, nsmul_eq_mul]
  have hcard : (Fintype.card C : ℝ) = (8 * (W : ℝ)) ^ 2 := by
    simp [C, Fintype.card_prod, pow_two]
  rw [hcard]

theorem SlotMarking.lit_mass (m : SlotMarking g Z)
    {P : Measure (Fin M → RationalField)} [IsProbabilityMeasure P]
    (t : ∀ z, SlotTag g z) (ht : ∀ z : ↥Z, m.tag z = t z) (i : Fin M) :
    (∑ z ∈ Z, P.real (g.center S ∩ {X | (t z).atStep X i})) = P.real (g.center S ∩ m.lit i) := by
  let U (z : BraidSpace) := g.center S ∩ {X | (t z).atStep X i}
  have hm (z) : MeasurableSet (U z) := (g.center_meas S).inter ((t z).step_meas i)
  have hd : PairwiseDisjoint (↑Z) U := by
    intro z hz z' hz' h
    refine disjoint_left.mpr fun X hx hy => h ?_
    have he : (⟨z, hz⟩ : ↥Z) = ⟨z', hz'⟩ := SlotMarking.only
      (t := m) (X := X) (i := i) (by rw [ht]; exact hx.2) (by rw [ht]; exact hy.2)
    exact congrArg Subtype.val he
  refine (measureReal_biUnion_finset (μ := P) (s := Z) hd (fun z _ => hm z)).symm.trans ?_
  refine congrArg P.real ?_
  ext X
  constructor
  · intro h
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp h
    exact ⟨hx.1, ⟨z, hz⟩, by rw [ht]; exact hx.2⟩
  rintro ⟨hx, z, hz⟩
  rw [ht] at hz
  exact mem_iUnion₂.mpr ⟨z, z.property, hx, hz⟩

end FPP3
