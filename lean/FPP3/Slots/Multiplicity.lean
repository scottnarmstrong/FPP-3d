module

public import FPP3.Slots.Test
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting the possible sites of a change at its output
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable {Z : Finset BraidSpace} {N Q : ℕ} {j : Fin N} {U V : Set (Fin M → RationalField)}
    (r : SlotRow g Z M N)

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

theorem SlotRow.out_mass (j : Fin N) (i : Fin M) (hV : MeasurableSet V) :
    (∑ z : ↥Z, (P).real (V ∩ r.outAt j i z)) ≤ (P).real (V ∩ r.atBox j (r.plan.box i)) := by
  have hd : Pairwise (Function.onFun Disjoint fun z : ↥Z => V ∩ r.outAt j i z) := by
    intro z z' hn
    exact disjoint_left.mpr fun _ hx hy => hn (r.tags.distinct hx.2.2 hy.2.2)
  rw [← measureReal_iUnion_fintype hd (fun z => hV.inter (r.out_meas _ _ _))]
  exact measureReal_mono (iUnion_subset fun _ _ h => ⟨h.1,h.2.1.2⟩)

theorem SlotRow.group (f : Fin M → ℝ) :
    (∑ i, f (r.plan.box i)) =
      ∑ w, ((Finset.univ.filter fun i => r.plan.box i = w).card : ℝ) * f w := by
  calc
    _ = ∑ i, ∑ w, if r.plan.box i = w then f w else 0 := by simp
    _ = _ := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun w _ => ?_
      rw [← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]

theorem SlotRow.multiplicity (j : Fin N) (hV : MeasurableSet V)
    (hbox : ∀ w, (Finset.univ.filter fun i => r.plan.box i = w).card ≤ Q^20) :
    (∑ i, ∑ z : ↥Z, (P).real (V ∩ r.outAt j i z)) ≤ (Q:ℝ)^20 * (P).real V := by
  refine (Finset.sum_le_sum (fun i _ => r.out_mass (ν := ν) j i hV)).trans ?_
  have hd : Pairwise (Function.onFun Disjoint fun w => V ∩ r.atBox j w) := by
    intro w w' hn
    exact disjoint_left.mpr fun _ hx hy => hn (r.box_unique hx.2 hy.2)
  have he : (∑ w, (P).real (V ∩ r.atBox j w)) ≤ (P).real V := by
    rw [← measureReal_iUnion_fintype hd (fun w => hV.inter (r.box_meas _ _))]
    exact measureReal_mono (iUnion_subset fun _ => inter_subset_left)
  rw [r.group (fun w => (P).real (V ∩ r.atBox j w))]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ (Q:ℝ)^20))
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun w _ => mul_le_mul_of_nonneg_right
    (by exact_mod_cast hbox w) measureReal_nonneg

end FPP3
