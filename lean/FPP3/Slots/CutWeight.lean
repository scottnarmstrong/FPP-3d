module

public import FPP3.Slots.CutMass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing at a cut
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

variable [IsProbabilityMeasure P] (q : FreshCut P)

theorem FreshCut.prod_avg (hf : RelayBound P f 1) (hg : RelayBound P g 1) :
    (∫ x, f x * q.avg g x ∂P) = ∫ x, q.avg f x * q.avg g x ∂P := by
  rw [← q.integral (hf.mul_unit (q.avg_bound hg)).integrable]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  simp only [FreshCut.avg, q.erase, integral_mul_const]

theorem FreshCut.reverse (hf : RelayBound P f 1) (hg : RelayBound P g 1) :
    (∫ x, f x * q.avg g x ∂P) = ∫ x, q.avg f x * g x ∂P := by
  rw [q.prod_avg hf hg]
  simp_rw [mul_comm (q.avg f _)]
  rw [q.prod_avg hg hf]

theorem FreshCut.set_avg (hU : MeasurableSet U) (hf : RelayBound P f 1) :
    (∫ x in U, q.avg f x ∂P) = ∫ x, q.mass U x * f x ∂P := by
  rw [← integral_indicator hU, FreshCut.mass,← q.reverse (relayBound_one P hU) hf]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  by_cases h : x ∈ U <;> simp [h]

omit [IsProbabilityMeasure P] in
theorem FreshCut.mass_inter (hU : MeasurableSet U) (hV : MeasurableSet V)
    (h : ∀ x ∈ U, ∀ y ∈ U, q.keeps x y → (x ∈ V ↔ y ∈ V)) {x : Ω} (hx : x ∈ U) :
    q.mass (U ∩ V) x = V.indicator (q.mass U) x := by
  rw [FreshCut.mass, q.avg_event (hU.inter hV)]
  by_cases ht : x ∈ V
  · have he : q.splice x ⁻¹' (U ∩ V) = q.splice x ⁻¹' U := by
      exact Set.ext fun y => ⟨fun hy => hy.1,fun hy =>
        ⟨hy,(h _ hy x hx (q.erase x y)).mpr ht⟩⟩
    rw [he,indicator_of_mem ht,FreshCut.mass,q.avg_event hU]
  have he : q.splice x ⁻¹' (U ∩ V) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun y hy => ?_
    exact ht ((h _ hy.1 x hx (q.erase x y)).mp hy.2)
  rw [he,indicator_of_notMem ht,measureReal_empty]

theorem FreshCut.class_identity (hU : MeasurableSet U) (hV : MeasurableSet V)
    (h : ∀ x ∈ U, ∀ y ∈ U, q.keeps x y → (x ∈ V ↔ y ∈ V))
    (hf : RelayBound P f 1) :
    (∫ x in U ∩ V, q.avg (U.indicator f) x ∂P) =
      ∫ x in U ∩ V, q.mass U x * f x ∂P := by
  rw [q.set_avg (hU.inter hV) (hf.indicator hU),← integral_indicator (hU.inter hV)]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  dsimp only
  by_cases hx : x ∈ U
  · rw [q.mass_inter hU hV h hx]
    by_cases hv : x ∈ V <;> simp [hx,hv]
  simp [hx]

theorem FreshCut.sum_mass_le (q : FreshCut P) (U : Fin N → Set Ω)
    (hU : ∀ j, MeasurableSet (U j))
    (h : ∀ j k, ∀ x ∈ U j, ∀ y ∈ U k, q.keeps x y → j = k) :
    ∑ j, P.real {x | 0 < q.mass (U j) x} ≤ 1 := by
  have hm (j : Fin N) : MeasurableSet {x | 0 < q.mass (U j) x} := measurableSet_lt measurable_const (q.mass_meas (hU j))
  have hd : Pairwise (Function.onFun Disjoint fun j => {x | 0 < q.mass (U j) x}) := by
    intro j k hne
    refine disjoint_left.mpr fun x hx hx' => ?_
    obtain ⟨y,hy⟩ := q.mass_open (hU j) hx
    obtain ⟨z,hz⟩ := q.mass_open (hU k) hx'
    exact hne (h j k _ hy _ hz (fun u => (q.erase x y u).trans (q.erase x z u).symm))
  rw [← measureReal_iUnion_fintype hd hm]
  exact measureReal_le_one

end FPP3
