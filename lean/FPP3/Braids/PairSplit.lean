module

public import FPP3.Braids.PairedEvents
public import FPP3.Braids.TestCovariance
public import IsotropicVariance.Infra.EfronStein.Coordinates
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Splitting one independent coordinate
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J R : Type*}
variable {A B : J → Set (ι → R)}
variable {C : Set ((ι → R) × (ι → R))}
variable {x x' y y' : ι → R} {i : ι}
open IsotropicVariance.Infra.EfronStein
variable {S : Set ι} {z : (ι → R) × (ι → R)}

noncomputable def pairSplit {ι R : Type*} (S : Set ι) (z : (ι → R) × (ι → R)) : (ι → R) × (ι → R) :=
  (z.1,resample S z.2 z.1)

noncomputable def swapAt {ι R : Type*} (i : ι) (z : (ι → R) × (ι → R)) : (ι → R) × (ι → R) :=
  (resample ({i}ᶜ : Set ι) z.1 z.2,resample ({i}ᶜ : Set ι) z.2 z.1)

theorem pairSplit_empty (z : (ι → R) × (ι → R)) : pairSplit (∅ : Set ι) z = (z.1,z.1) := by
  classical
  refine Prod.ext rfl (funext fun j => ?_)
  simp [pairSplit,resample]

theorem pairSplit_univ (z : (ι → R) × (ι → R)) : pairSplit univ z = z := by
  classical
  refine Prod.ext rfl (funext fun j => ?_)
  simp [pairSplit,resample]

theorem pairSplit_measurable [MeasurableSpace R] (S : Set ι) :
    Measurable (pairSplit (R := R) S) :=
  measurable_fst.prodMk ((measurable_resample S).comp measurable_swap)

theorem swapAt_measurePreserving [MeasurableSpace R] (μ : ι → Measure R)
    [∀ j, IsProbabilityMeasure (μ j)] (i : ι) :
    MeasurePreserving (swapAt i)
      ((Measure.infinitePi μ).prod (Measure.infinitePi μ))
      ((Measure.infinitePi μ).prod (Measure.infinitePi μ)) :=
  measurePreserving_swap_outside μ ({i}ᶜ : Set ι)

theorem split_insert (hi : i ∉ S) (z : (ι → R) × (ι → R)) :
    pairSplit (insert i S) z = ((pairSplit S z).1,(pairSplit S (swapAt i z)).2) := by
  classical
  refine Prod.ext rfl (funext fun j => ?_)
  by_cases hj : j = i
  · subst j
    simp [pairSplit,swapAt,resample,hi]
  · simp [pairSplit,swapAt,resample,hj]

theorem split_insert_swap (hi : i ∉ S) (z : (ι → R) × (ι → R)) :
    pairSplit (insert i S) (swapAt i z) = ((pairSplit S (swapAt i z)).1,(pairSplit S z).2) := by
  classical
  refine Prod.ext rfl (funext fun j => ?_)
  by_cases hj : j = i
  · subst j
    simp [pairSplit,swapAt,resample,hi]
  · simp [pairSplit,swapAt,resample,hj]

theorem split_off_coordinate (z : (ι → R) × (ι → R)) {j : ι} (hj : j ≠ i) :
    (pairSplit S z).1 j = (pairSplit S (swapAt i z)).1 j ∧
    (pairSplit S z).2 j = (pairSplit S (swapAt i z)).2 j := by
  classical
  simp [pairSplit,swapAt,resample,hj]

theorem split_on_coordinate (hi : i ∉ S) (z : (ι → R) × (ι → R)) :
    (pairSplit S z).2 i = (pairSplit S z).1 i ∧
    (pairSplit S (swapAt i z)).2 i = (pairSplit S (swapAt i z)).1 i :=
  ⟨resample_apply_of_notMem hi,resample_apply_of_notMem hi⟩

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

theorem split_comparable (hi : i ∉ S) (z : (ι → R) × (ι → R)) :
    pairSplit S z ≤ pairSplit S (swapAt i z) ∨ pairSplit S (swapAt i z) ≤ pairSplit S z := by
  obtain ⟨hl,hr⟩ := split_on_coordinate hi z
  rcases le_total ((pairSplit S z).1 i) ((pairSplit S (swapAt i z)).1 i) with h | h
  · left
    constructor
    · intro j
      by_cases hj : j = i
      · subst j
        exact h
      · exact (split_off_coordinate (S := S) z hj).1.le
    · intro j
      by_cases hj : j = i
      · subst j
        exact hl.le.trans (h.trans hr.ge)
      · exact (split_off_coordinate (S := S) z hj).2.le
  · right
    constructor
    · intro j
      by_cases hj : j = i
      · subst j
        exact h
      · exact (split_off_coordinate (S := S) z hj).1.ge
    · intro j
      by_cases hj : j = i
      · subst j
        exact hr.le.trans (h.trans hl.ge)
      · exact (split_off_coordinate (S := S) z hj).2.ge

theorem split_exchange (hc : IsLowerSet C) (hw : CoordinateWitness C)
    (hi : i ∉ S) (z : (ι → R) × (ι → R)) :
    eventTest C (pairSplit S z) + eventTest C (pairSplit S (swapAt i z)) ≤
      eventTest C (pairSplit (insert i S) z) + eventTest C (pairSplit (insert i S) (swapAt i z)) := by
  rw [split_insert hi z,split_insert_swap hi z]
  exact lower_exchange hc hw (i := i)
    (fun j hj => (split_off_coordinate (S := S) z hj).1)
    (fun j hj => (split_off_coordinate (S := S) z hj).2) (split_comparable hi z)

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}

theorem unitTest_integral_comp {T : Ξ → Ω} (hT : MeasurePreserving T Q P)
    (hf : Measurable f) :
    (∫ x, f (T x) ∂Q) = ∫ x, f x ∂P := by
  rw [← integral_map hT.measurable.aemeasurable hf.aestronglyMeasurable,hT.map_eq]

theorem swap_integral [IsFiniteMeasure P] {T : Ω → Ω} (hT : MeasurePreserving T P P)
    (hf : Measurable f) (hf' : UnitTest f) (hg : Measurable g) (hg' : UnitTest g)
    (h : ∀ x, f x + f (T x) ≤ g x + g (T x)) :
    (∫ x, f x ∂P) ≤ ∫ x, g x ∂P := by
  have hi := hf'.integrable (P := P) hf
  have hj := hg'.integrable (P := P) hg
  have hi' := (hf'.comp T).integrable (P := P) (hf.comp hT.measurable)
  have hj' := (hg'.comp T).integrable (P := P) (hg.comp hT.measurable)
  have he := integral_mono (hi.add hi') (hj.add hj') h
  simp only [Pi.add_apply] at he
  rw [integral_add hi hi',integral_add hj hj',unitTest_integral_comp hT hf,
    unitTest_integral_comp hT hg] at he
  linarith only [he]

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

theorem pair_split_law [MeasurableSpace R] (μ : ι → Measure R) [∀ j, IsProbabilityMeasure (μ j)]
    (hC : MeasurableSet C) (hc : IsLowerSet C) (hw : CoordinateWitness C)
    (hi : i ∉ S) :
    (∫ z, eventTest C (pairSplit S z) ∂((Measure.infinitePi μ).prod (Measure.infinitePi μ))) ≤
      ∫ z, eventTest C (pairSplit (insert i S) z) ∂((Measure.infinitePi μ).prod (Measure.infinitePi μ)) :=
  swap_integral (swapAt_measurePreserving μ i)
    ((eventTest_measurable hC).comp (pairSplit_measurable S))
    ((eventTest_unit C).comp (pairSplit S))
    ((eventTest_measurable hC).comp (pairSplit_measurable (insert i S)))
    ((eventTest_unit C).comp (pairSplit (insert i S)))
    (split_exchange hc hw hi)

end FPP3
