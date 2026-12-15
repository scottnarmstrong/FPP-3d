module

public import FPP3.Braids.LeadSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Which data determine the strict first response
-/

@[expose] public section

namespace FPP3

variable {A A' B B' : Prop} {u u' v v' d d' e e' T C D c : ℝ}


def EligibleShift (A A' : Prop) (u u' T C d d' : ℝ) : Prop :=
  (A ∧ u ≤ T ↔ A' ∧ u' ≤ T+C) ∧
  (A ∧ u ≤ T → u' = u+C ∧ d' = d)

theorem EligibleShift.symm (h : EligibleShift A A' u u' T C d d') :
    EligibleShift A' A u' u (T+C) (-C) d' d := by
  refine ⟨?_,fun hx => ?_⟩
  · rw [show T+C + -C = T by ring]
    exact h.1.symm
  have he := h.2 (h.1.mpr hx)
  exact ⟨by linarith only [he.1],he.2.symm⟩

theorem EligibleShift.lag (h : EligibleShift A A' u u' (T-c) D d d') (C : ℝ) :
    EligibleShift A A' (u+c) (u'+(c+C-D)) T C d d' := by
  refine ⟨?_,fun hx => ?_⟩
  · have hl : u+c ≤ T ↔ u ≤ T-c := by constructor <;> intro hx <;> linarith
    have hr : u'+(c+C-D) ≤ T+C ↔ u' ≤ T-c+D := by constructor <;> intro hx <;> linarith
    rw [hl,hr]
    exact h.1
  have he := h.2 ⟨hx.1,by linarith only [hx.2]⟩
  exact ⟨by linarith only [he.1],he.2⟩

theorem EligibleShift.lead (hu : EligibleShift A A' u u' T C d d')
    (hv : EligibleShift B B' v v' T C e e') (hh : A ∧ u ≤ T ∧ (¬B ∨ u < v)) :
    A' ∧ u' ≤ T+C ∧ (¬B' ∨ u' < v') := by
  have hx := hu.1.mp ⟨hh.1,hh.2.1⟩
  have he := (hu.2 ⟨hh.1,hh.2.1⟩).1
  refine ⟨hx.1,hx.2,or_iff_not_imp_left.mpr fun h => ?_⟩
  rcases le_or_gt v' (T+C) with hl|hl
  · have hy := hv.1.mpr ⟨not_not.mp h,hl⟩
    exact (by linarith only [he,(hv.2 hy).1,hh.2.2.resolve_left (not_not.mpr hy.1)])
  exact hx.2.trans_lt hl

theorem EligibleShift.response (hu : EligibleShift A A' u u' T C d d')
    (hv : EligibleShift B B' v v' T C e e') :
    leadWeight A' B' u' v' (T+C) * d' = leadWeight A B u v T * d := by
  unfold leadWeight
  by_cases hh : A ∧ u ≤ T ∧ (¬B ∨ u < v)
  · rw [ite_eq_left hh,ite_eq_left (hu.lead hv hh),(hu.2 ⟨hh.1,hh.2.1⟩).2]
  have hn : ¬ (A' ∧ u' ≤ T+C ∧ (¬B' ∨ u' < v')) := by
    intro hx
    have he := hu.symm.lead hv.symm hx
    rw [show T+C + -C = T by ring] at he
    exact hh he
  rw [ite_eq_right hh,ite_eq_right hn,zero_mul,zero_mul]

end FPP3
