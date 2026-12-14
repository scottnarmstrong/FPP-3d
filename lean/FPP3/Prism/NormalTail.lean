module

public import FPP3.Prism.CoordinateLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A simultaneous Gaussian tail for all the coordinates
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {ι Ω : Type*} [Fintype ι] [MeasurableSpace Ω] {P : Measure Ω}
  {X : Ω → ι → ℝ} {D : ℝ}

theorem standard_abs_tail (hD : 0 ≤ D) :
    (gaussianReal 0 1).real {x | D < |x|} ≤ 2 * exp (-(D ^ 2) / 2) := by
  let G := gaussianReal 0 1
  have hh : {x | D < |x|} ⊆ {x | D ≤ x} ∪ {x | x ≤ -D} := by
    intro x h
    rcases lt_abs.mp (show D < |x| from h) with h | h
    · exact Or.inl h.le
    exact Or.inr (by linarith : x ≤ -D)
  have he (t : ℝ) : mgf id G t = exp (t ^ 2 / 2) := by
    simp [G, mgf_id_gaussianReal]
  have hi (t : ℝ) : Integrable (fun x => exp (t * id x)) G :=
    integrable_exp_mul_gaussianReal t
  refine (measureReal_mono hh).trans ((measureReal_union_le _ _).trans ?_)
  refine (add_le_add (measure_ge_le_exp_mul_mgf D hD (hi D))
    (measure_le_le_exp_mul_mgf (-D) (neg_nonpos.mpr hD) (hi (-D)))).trans_eq ?_
  rw [he, he, ← exp_add, ← exp_add, two_mul]
  congr 2 <;> ring

theorem normalVector_tail (hD : 0 ≤ D) (hX : MeasurePreserving X P (normalVector ι)) :
    P.real {ω | ∃ i, D < |X ω i|} ≤
      (Fintype.card ι : ℝ) * (2 * exp (-(D ^ 2) / 2)) := by
  let A := {x : ℝ | D < |x|}
  have hA : MeasurableSet A := measurableSet_lt measurable_const continuous_abs.measurable
  have h (i : ι) : P.real {ω | D < |X ω i|} ≤ 2 * exp (-(D ^ 2) / 2) := by
    have hm : MeasurePreserving (fun ω => X ω i) P (gaussianReal 0 1) :=
      (measurePreserving_eval (fun _ : ι => gaussianReal 0 1) i).comp hX
    exact (hm.measureReal_preimage hA.nullMeasurableSet).le.trans (standard_abs_tail hD)
  rw [Set.ofPred_exists]
  refine (measureReal_iUnion_fintype_le _).trans ?_
  simpa only [Finset.sum_const, nsmul_eq_mul, Finset.card_univ] using
    Finset.sum_le_sum (s := Finset.univ) fun i _ => h i

theorem three_normal_tail {Y Z : Ω → ι → ℝ}
    (hD : 0 ≤ D) (hX : MeasurePreserving X P (normalVector ι))
    (hY : MeasurePreserving Y P (normalVector ι)) (hZ : MeasurePreserving Z P (normalVector ι)) :
    ∃ B : Set Ω, MeasurableSet B ∧
      P.real B ≤ 6 * (Fintype.card ι : ℝ) * exp (-(D ^ 2) / 2) ∧
      ∀ ω ∉ B, (∀ i, |X ω i| ≤ D) ∧ (∀ i, |Y ω i| ≤ D) ∧ (∀ i, |Z ω i| ≤ D) := by
  let A := fun (V : Ω → ι → ℝ) => {ω | ∃ i, D < |V ω i|}
  have hm (V : Ω → ι → ℝ) (hv : Measurable V) : MeasurableSet (A V) := by
    unfold A
    rw [Set.ofPred_exists]
    exact MeasurableSet.iUnion fun i => measurableSet_lt measurable_const
      (continuous_abs.measurable.comp ((measurable_pi_apply i).comp hv))
  refine ⟨A X ∪ A Y ∪ A Z, ((hm X hX.measurable).union (hm Y hY.measurable)).union
    (hm Z hZ.measurable), ?_, fun ω hω => ?_⟩
  · refine (measureReal_union_le _ _).trans
      ((add_le_add ((measureReal_union_le _ _).trans (add_le_add (normalVector_tail hD hX)
        (normalVector_tail hD hY))) (normalVector_tail hD hZ)).trans_eq ?_)
    ring
  exact ⟨fun i => le_of_not_gt fun h => hω (Or.inl (Or.inl ⟨i,h⟩)),
    fun i => le_of_not_gt fun h => hω (Or.inl (Or.inr ⟨i,h⟩)),
    fun i => le_of_not_gt fun h => hω (Or.inr ⟨i,h⟩)⟩

end FPP3
