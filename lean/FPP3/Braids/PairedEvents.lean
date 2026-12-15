module

public import FPP3.Braids.TestCovariance
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting witnesses across a swap
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J R : Type*} [LinearOrder R]
variable {A B : J → Set (ι → R)}
variable {C : Set ((ι → R) × (ι → R))}
variable {x x' y y' : ι → R} {i : ι}

def pairedEvent {X J : Type*} (A B : J → Set X) : Set (X × X) :=
  {z | ∃ j, z.1 ∈ A j ∧ z.2 ∈ B j}

def commonEvent {X J : Type*} (A B : J → Set X) : Set X :=
  {x | ∃ j, x ∈ A j ∧ x ∈ B j}

def IgnoresCoordinate {ι R : Type*} (E : Set (ι → R)) (i : ι) : Prop :=
  ∀ x y, (∀ j, j ≠ i → x j = y j) → x ∈ E → y ∈ E

def DisjointWitnesses {ι R J : Type*} (A B : J → Set (ι → R)) : Prop :=
  ∀ j i, IgnoresCoordinate (A j) i ∨ IgnoresCoordinate (B j) i

theorem pairedEvent_measurable {X : Type*} [MeasurableSpace X] [Countable J]
    {A B : J → Set X} (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j)) :
    MeasurableSet (pairedEvent A B) := by
  have he : pairedEvent A B = ⋃ j, A j ×ˢ B j := by
    ext z
    simp only [pairedEvent,mem_ofPred_eq,mem_iUnion,mem_prod]
  rw [he]
  exact MeasurableSet.iUnion fun j => (hA j).prod (hB j)

theorem commonEvent_measurable {X : Type*} [MeasurableSpace X] [Countable J]
    {A B : J → Set X} (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j)) :
    MeasurableSet (commonEvent A B) :=
  (measurable_id.prodMk measurable_id) (pairedEvent_measurable hA hB)

def CoordinateWitness {ι R : Type*} (C : Set ((ι → R) × (ι → R))) : Prop :=
  ∀ (i : ι) (x y x' y' : ι → R), (∀ j, j ≠ i → x j = x' j) →
    (∀ j, j ≠ i → y j = y' j) → (x,y) ∈ C → (x',y) ∈ C ∨ (x,y') ∈ C

omit [LinearOrder R] in
theorem pairedEvent_witness (h : DisjointWitnesses A B) : CoordinateWitness (pairedEvent A B) := by
  rintro i x y x' y' hx hy ⟨j,h₁,h₂⟩
  rcases h j i with hj | hj
  · exact Or.inl ⟨j,hj _ _ hx h₁,h₂⟩
  · exact Or.inr ⟨j,h₁,hj _ _ hy h₂⟩

theorem pairedEvent_lower (hA : ∀ j, IsLowerSet (A j)) (hB : ∀ j, IsLowerSet (B j)) :
    IsLowerSet (pairedEvent A B) := by
  rintro x y hxy ⟨j,h₁,h₂⟩
  exact ⟨j,hA _ hxy.1 h₁,hB _ hxy.2 h₂⟩

theorem event_pair_one {X : Type*} {D : Set X} {a b : X} (h : a ∈ D ∨ b ∈ D) :
    1 ≤ eventTest D a + eventTest D b := by
  rcases h with ha | hb
  · rw [eventTest_mem ha]
    exact le_add_of_nonneg_right (eventTest_unit _ _).1
  · rw [eventTest_mem hb]
    exact le_add_of_nonneg_left (eventTest_unit _ _).1

theorem indicator_exchange {X : Type*} {D : Set X} {a b c d : X}
    (h₁ : a ∈ D ∨ b ∈ D → c ∈ D ∨ d ∈ D)
    (h₂ : a ∈ D → b ∈ D → c ∈ D ∧ d ∈ D) :
    eventTest D a + eventTest D b ≤ eventTest D c + eventTest D d := by
  by_cases ha : a ∈ D
  · by_cases hb : b ∈ D
    · obtain ⟨hc,hd⟩ := h₂ ha hb
      rw [eventTest_mem ha,eventTest_mem hb,eventTest_mem hc,eventTest_mem hd]
    · rw [eventTest_mem ha,eventTest_notMem hb,add_zero]
      exact event_pair_one (h₁ (Or.inl ha))
  · rw [eventTest_notMem ha,zero_add]
    by_cases hb : b ∈ D
    · rw [eventTest_mem hb]
      exact event_pair_one (h₁ (Or.inr hb))
    · rw [eventTest_notMem hb]
      exact add_nonneg (eventTest_unit _ _).1 (eventTest_unit _ _).1

theorem lower_exchange (hc : IsLowerSet C) (hw : CoordinateWitness C)
    (hx : ∀ j, j ≠ i → x j = x' j) (hy : ∀ j, j ≠ i → y j = y' j)
    (h : (x ≤ x' ∧ y ≤ y') ∨ (x' ≤ x ∧ y' ≤ y)) :
    eventTest C (x,y) + eventTest C (x',y') ≤
      eventTest C (x,y') + eventTest C (x',y) := by
  apply indicator_exchange
  · rintro (ha | hb)
    · exact (hw i x y x' y' hx hy ha).symm
    · exact hw i x' y' x y (fun j hj => (hx j hj).symm) (fun j hj => (hy j hj).symm) hb
  · intro ha hb
    rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
    · exact ⟨hc (Prod.mk_le_mk.mpr ⟨h₁,le_rfl⟩) hb,hc (Prod.mk_le_mk.mpr ⟨le_rfl,h₂⟩) hb⟩
    · exact ⟨hc (Prod.mk_le_mk.mpr ⟨le_rfl,h₂⟩) ha,hc (Prod.mk_le_mk.mpr ⟨h₁,le_rfl⟩) ha⟩

end FPP3
