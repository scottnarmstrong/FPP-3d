module

public import FPP3.Braids.PairSplit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The paired inequality and Harris association
-/

public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J R : Type*} [LinearOrder R]
variable {A B : J → Set (ι → R)}
variable {C : Set ((ι → R) × (ι → R))}
variable {x x' y y' : ι → R} {i : ι}
open IsotropicVariance.Infra.EfronStein
variable {S : Set ι} {z : (ι → R) × (ι → R)}

theorem split_finite [MeasurableSpace R] (μ : ι → Measure R) [∀ j, IsProbabilityMeasure (μ j)]
    (hC : MeasurableSet C) (hc : IsLowerSet C) (hw : CoordinateWitness C)
    (F : Finset ι) :
    (∫ z, eventTest C (z.1,z.1) ∂((Measure.infinitePi μ).prod (Measure.infinitePi μ))) ≤
      ∫ z, eventTest C (pairSplit (F : Set ι) z) ∂((Measure.infinitePi μ).prod (Measure.infinitePi μ)) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp only [Finset.coe_empty,pairSplit_empty,le_refl]
  | @insert i F hi ih =>
    rw [Finset.coe_insert]
    exact ih.trans (pair_split_law μ hC hc hw (show i ∉ (F : Set ι) from hi))

theorem split_all [MeasurableSpace R] [Fintype ι] (μ : ι → Measure R) [∀ j, IsProbabilityMeasure (μ j)]
    (hC : MeasurableSet C) (hc : IsLowerSet C) (hw : CoordinateWitness C) :
    (∫ z, eventTest C (z.1,z.1) ∂((Measure.infinitePi μ).prod (Measure.infinitePi μ))) ≤
      ∫ z, eventTest C z ∂((Measure.infinitePi μ).prod (Measure.infinitePi μ)) := by
  simpa only [Finset.coe_univ,pairSplit_univ] using split_finite μ hC hc hw Finset.univ

theorem split_probability [MeasurableSpace R] [Fintype ι] (μ : ι → Measure R) [∀ j, IsProbabilityMeasure (μ j)]
    (hC : MeasurableSet C) (hc : IsLowerSet C) (hw : CoordinateWitness C) :
    (Measure.infinitePi μ).real {x | (x,x) ∈ C} ≤ ((Measure.infinitePi μ).prod (Measure.infinitePi μ)).real C := by
  let P := Measure.infinitePi μ
  let E := {x | (x,x) ∈ C}
  have hE : MeasurableSet E := (measurable_id.prodMk measurable_id) hC
  have he := split_all μ hC hc hw
  rw [eventTest_integral _ hC] at he
  rw [← eventTest_integral _ hE]
  have hf : MeasurePreserving Prod.fst (P.prod P) P := measurePreserving_fst
  refine le_trans (unitTest_integral_comp hf (eventTest_measurable hE)).symm.le ?_
  have hEq : (fun z : (ι → R) × (ι → R) => eventTest E z.1) =
      fun z => eventTest C (z.1,z.1) := by
    funext z
    by_cases hz : (z.1,z.1) ∈ C
    · exact (eventTest_mem (E := E) (x := z.1) hz).trans (eventTest_mem hz).symm
    · exact (eventTest_notMem (E := E) (x := z.1) hz).trans (eventTest_notMem hz).symm
  rw [hEq]
  exact he

theorem paired_bound [MeasurableSpace R] [Fintype ι] [Countable J]
    (μ : ι → Measure R) [∀ j, IsProbabilityMeasure (μ j)]
    (hA : ∀ j, MeasurableSet (A j)) (ha : ∀ j, IsLowerSet (A j))
    (hB : ∀ j, MeasurableSet (B j)) (hb : ∀ j, IsLowerSet (B j))
    (hd : DisjointWitnesses A B) :
    (Measure.pi μ).real (commonEvent A B) ≤
      ((Measure.pi μ).prod (Measure.pi μ)).real (pairedEvent A B) := by
  have h := split_probability μ (pairedEvent_measurable hA hB) (pairedEvent_lower ha hb)
    (pairedEvent_witness hd)
  rw [Measure.infinitePi_eq_pi] at h
  exact h

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}

theorem harris_of_union [IsProbabilityMeasure P] (hF : MeasurableSet F)
    (h : P.real (E ∪ F) ≤ (P.prod P).real {z | z.1 ∈ E ∨ z.2 ∈ F}) :
    P.real E * P.real F ≤ P.real (E ∩ F) := by
  let L := E ×ˢ (univ : Set Ω)
  let R := (univ : Set Ω) ×ˢ F
  have he : {z : Ω × Ω | z.1 ∈ E ∨ z.2 ∈ F} = L ∪ R := by
    ext z
    simp [L,R]
  have hi : L ∩ R = E ×ˢ F := by
    ext z
    simp [L,R]
  have hh := measureReal_union_add_inter (μ := P.prod P) (s := L) (t := R)
    (MeasurableSet.univ.prod hF)
  rw [hi,measureReal_prod_prod] at hh
  have hL : (P.prod P).real L = P.real E := by simp [L,measureReal_prod_prod]
  have hR : (P.prod P).real R = P.real F := by simp [R,measureReal_prod_prod]
  rw [he] at h
  linarith only [h,hh,hL,hR,measureReal_union_add_inter (μ := P) (s := E) hF]

end FPP3

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J R : Type*} [LinearOrder R]
variable {A B : J → Set (ι → R)}
variable {C : Set ((ι → R) × (ι → R))}
variable {x x' y y' : ι → R} {i : ι}
open IsotropicVariance.Infra.EfronStein
variable {S : Set ι} {z : (ι → R) × (ι → R)}

theorem harris_bound [MeasurableSpace R] [Fintype ι] (μ : ι → Measure R) [∀ j, IsProbabilityMeasure (μ j)]
    {E F : Set (ι → R)} (hE : MeasurableSet E) (he : IsLowerSet E)
    (hF : MeasurableSet F) (hf : IsLowerSet F) :
    (Measure.pi μ).real E * (Measure.pi μ).real F ≤ (Measure.pi μ).real (E ∩ F) := by
  let D := {z : (ι → R) × (ι → R) | z.1 ∈ E ∨ z.2 ∈ F}
  have hm : MeasurableSet D := (measurable_fst hE).union (measurable_snd hF)
  have hl : IsLowerSet D := by
    intro x y hxy h
    exact h.imp (he hxy.1) (hf hxy.2)
  have hw : CoordinateWitness D := by
    rintro i x y x' y' _ _ (h | h)
    · exact Or.inr (Or.inl h)
    · exact Or.inl (Or.inr h)
  have hh := split_probability μ hm hl hw
  rw [Measure.infinitePi_eq_pi] at hh
  exact harris_of_union hF hh

end FPP3
