module

public import FPP3.Braids.CylinderConvergence
public import FPP3.Braids.PairedEvents
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximation errors for a finite list
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω J : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A B A' B' : J → Set Ω} {D E : Set Ω} {ε : ℝ}

def ListAgreement {Ω J : Type*} (D : Set Ω) (A A' : J → Set Ω) : Prop :=
  ∀ j, AgreementOff D (A j) (A' j)

omit [MeasurableSpace Ω] in
theorem ListAgreement.common (hA : ListAgreement D A A') (hB : ListAgreement E B B') :
    AgreementOff (D ∪ E) (commonEvent A B) (commonEvent A' B') := by
  intro ω hω
  have hd : ω ∉ D := fun h => hω (Or.inl h)
  have he : ω ∉ E := fun h => hω (Or.inr h)
  exact exists_congr fun j => and_congr (hA j ω hd) (hB j ω he)

omit [MeasurableSpace Ω] in
theorem ListAgreement.paired (hA : ListAgreement D A A') (hB : ListAgreement E B B') :
    AgreementOff ((D ×ˢ univ) ∪ (univ ×ˢ E)) (pairedEvent A B) (pairedEvent A' B') := by
  intro z hz
  have hd : z.1 ∉ D := fun h => hz (Or.inl ⟨h,mem_univ _⟩)
  have he : z.2 ∉ E := fun h => hz (Or.inr ⟨mem_univ _,h⟩)
  exact exists_congr fun j => and_congr (hA j z.1 hd) (hB j z.2 he)

theorem pair_error_bound [IsProbabilityMeasure P] (D E : Set Ω) :
    (P.prod P).real ((D ×ˢ univ) ∪ (univ ×ˢ E)) ≤ P.real D + P.real E := by
  refine (measureReal_union_le _ _).trans_eq ?_
  simp [measureReal_prod_prod]

theorem paired_agreement [IsProbabilityMeasure P]
    (hA : ListAgreement D A A') (hB : ListAgreement E B B')
    (h : P.real (commonEvent A' B') ≤ (P.prod P).real (pairedEvent A' B')) :
    P.real (commonEvent A B) ≤ (P.prod P).real (pairedEvent A B) +
      2 * (P.real D + P.real E) := by
  have hc := (hA.common hB).measure_le (P := P)
  have hp := (hA.paired hB).symm.measure_le (P := P.prod P)
  linarith only [hc,hp,h,measureReal_union_le (μ := P) D E,pair_error_bound (P := P) D E]

theorem paired_approximation [IsProbabilityMeasure P]
    (h : ∀ ε : ℝ, 0 < ε → ∃ (A' B' : J → Set Ω) (D E : Set Ω),
      P.real D ≤ ε ∧ P.real E ≤ ε ∧ ListAgreement D A A' ∧ ListAgreement E B B' ∧
        P.real (commonEvent A' B') ≤ (P.prod P).real (pairedEvent A' B')) :
    P.real (commonEvent A B) ≤ (P.prod P).real (pairedEvent A B) := by
  by_contra! hh
  have hε := div_pos (sub_pos.mpr hh) (by norm_num : (0:ℝ) < 8)
  obtain ⟨A',B',D,E,hd,he,hA,hB,hp⟩ := h _ hε
  linarith only [paired_agreement hA hB hp,hd,he,hh]

theorem list_error [Fintype J] [IsFiniteMeasure P] (hε : 0 < ε)
    (h : ∀ j, ∃ D : Set Ω, MeasurableSet D ∧ P.real D ≤ ε / ((Fintype.card J:ℝ)+1) ∧
      AgreementOff D (A j) (A' j)) :
    ∃ D : Set Ω, P.real D ≤ ε ∧ ListAgreement D A A' := by
  choose D _ hD he using h
  refine ⟨⋃ j, D j,?_,?_⟩
  · have hh := Finset.sum_le_sum (s := Finset.univ) fun j _ => hD j
    simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ] at hh
    refine (measureReal_iUnion_fintype_le D).trans (hh.trans ?_)
    rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith only [hε]
  · exact fun j ω hω => he j ω (fun h => hω (mem_iUnion.mpr ⟨j,h⟩))

end FPP3
