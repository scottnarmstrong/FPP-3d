module

public import FPP3.Prism.Incidence
public import FPP3.Prism.CollisionLoss
import Mathlib.Algebra.Order.Chebyshev

/-!
# Collision energy under a list constraint

The degree bound is needed only in the fine-to-coarse direction.
First split a fine atom into its joint atoms with the coarse value,
then forget the fine index after squaring.
-/

public section

open MeasureTheory Set Filter Finset

namespace FPP3

variable {Ω ι κ : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {E F : Set Ω} {N : ℕ}

theorem eventMass_cover_energy (hm : m ≤ mΩ) {A : ι → Set Ω} {s : Finset ι}
    (hE : MeasurableSet E) (hA : ∀ i ∈ s, MeasurableSet (A i)) (hs : s.card ≤ N)
    (h : ∀ ω ∈ E, ∃ i ∈ s, ω ∈ A i) :
    (∫ ω, eventMass P m E ω ^ 2 ∂P) ≤
      N * (∑ i ∈ s, ∫ ω, eventMass P m (A i) ω ^ 2 ∂P) := by
  let f := fun i ω => eventMass P m (A i) ω ^ 2
  have hi (i) (hi : i ∈ s) : Integrable (f i) P :=
    (eventMass_memLp hm (hA i hi)).integrable_sq
  have hh : ∀ᵐ ω ∂P, eventMass P m E ω ^ 2 ≤ N * (∑ i ∈ s, f i ω) := by
    filter_upwards [finite_event_cover (P := P) (m := m) hE hA h,
      eventMass_nonneg (P := P) (m := m) (E := E)] with ω hω hpos
    refine le_trans (pow_le_pow_left₀ hpos hω 2) ?_
    refine le_trans (sq_sum_le_card_mul_sum_sq (s := s)
      (f := fun i => eventMass P m (A i) ω)) ?_
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast hs) (sum_nonneg fun _ _ => sq_nonneg _)
  have hh' := integral_mono_ae (eventMass_memLp hm hE).integrable_sq
    ((integrable_finsetSum s hi).const_mul _) hh
  rw [integral_const_mul, integral_finsetSum s hi] at hh'
  exact hh'

theorem collisionEnergy_incident [Fintype ι] [Fintype κ] {D : Ω → ι} {C : Ω → κ} (hm : m ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hc : ∀ j, MeasurableSet {ω | C ω = j})
    (hE : MeasurableSet E) (hF : MeasurableSet F) (hEF : E ⊆ F) {A : ι → Finset κ}
    (hcard : ∀ i, (A i).card ≤ N) (h : ∀ ω ∈ E, C ω ∈ A (D ω)) :
    collisionEnergy P m D E ≤ N * collisionEnergy P m C F := by
  let Y := fun ω => (D ω, C ω)
  have hy (p : ι × κ) : MeasurableSet {ω | Y ω = p} := by
    have he : {ω | Y ω = p} = {ω | D ω = p.1} ∩ {ω | C ω = p.2} := by
      cases p
      ext ω
      simp only [Set.mem_ofPred_eq, Y, Prod.mk.injEq, Set.mem_inter_iff]
    rw [he]
    exact (hd _).inter (hc _)
  have hl := collisionEnergy_refinement (P := P) (D := Y) Prod.snd hm hy hc hE hF hEF
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg N))
  unfold collisionEnergy
  rw [Fintype.sum_prod_type, Finset.mul_sum]
  refine sum_le_sum fun i _ => ?_
  have hi := eventMass_cover_energy (P := P) (A := fun j => E ∩ {ω | Y ω = (i, j)})
    hm (hE.inter (hd i)) (fun j _ => hE.inter (hy _)) (hcard i)
    (fun ω hω => ⟨C ω, (show D ω = i from hω.2) ▸ h ω hω.1, hω.1,
      Prod.ext (show D ω = i from hω.2) rfl⟩)
  refine hi.trans (mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _))
  exact sum_le_sum_of_subset_of_nonneg (subset_univ (A i))
    (fun _ _ _ => integral_nonneg fun _ => sq_nonneg _)

end FPP3
