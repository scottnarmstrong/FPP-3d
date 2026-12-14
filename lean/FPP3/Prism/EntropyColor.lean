module

public import FPP3.Prism.SpliceEntropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Entropy cost of spatially disjoint families
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}

theorem spliceInformation_union {χ : Type*} (hq : UnitLikelihood q)
    (V : Finset χ) (J : χ → Set ι)
    (hd : ∀ v ∈ V, ∀ w ∈ V, v ≠ w → Disjoint (J v) (J w)) :
    (∑ v ∈ V, spliceInformation (J v) q) ≤ spliceInformation (⋃ v ∈ V, J v) q := by
  classical
  induction V using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact spliceInformation_nonneg _ hq
  | @insert v V hv ih =>
    have hh := ih (fun i hi j hj => hd i (Finset.mem_insert_of_mem hi) j
      (Finset.mem_insert_of_mem hj))
    have hj : Disjoint (J v) (⋃ w ∈ V, J w) := by
      refine Set.disjoint_left.mpr fun i hi hu => ?_
      obtain ⟨w,hw,hwi⟩ := Set.mem_iUnion₂.mp hu
      exact Set.disjoint_left.mp (hd v (Finset.mem_insert_self _ _) w (Finset.mem_insert_of_mem hw)
        (fun h => hv (h.symm ▸ hw))) hi hwi
    rw [Finset.sum_insert hv,Finset.set_biUnion_insert]
    exact (add_le_add_right hh _).trans (spliceInformation_disjoint hq hj)

theorem spliceInformation_colored (hq : UnitLikelihood q)
    {χ : Type*} (V : Finset χ) (J : χ → Set ι)
    {D : ℕ} (g : χ → ℕ) (hg : ∀ v ∈ V, g v < D)
    (hd : ∀ v ∈ V, ∀ w ∈ V, g v = g w → v ≠ w → Disjoint (J v) (J w)) :
    (∑ v ∈ V, spliceInformation (J v) q) ≤ D * atomInformation (normalVector ι) q := by
  have hh (v) (hv : v ∈ V) : g v ∈ Finset.range D := Finset.mem_range.mpr (hg v hv)
  rw [← Finset.sum_fiberwise_of_maps_to hh]
  have hi (i) (_ : i ∈ Finset.range D) :
      (∑ v ∈ V.filter (fun v => g v = i), spliceInformation (J v) q) ≤
        atomInformation (normalVector ι) q := by
    refine le_trans (spliceInformation_union hq _ J ?_) (spliceInformation_le _ hq)
    intro v hv w hw
    obtain ⟨hv',he⟩ := Finset.mem_filter.mp hv
    obtain ⟨hw',he'⟩ := Finset.mem_filter.mp hw
    exact hd v hv' w hw' (he.trans he'.symm)
  simpa only [Finset.sum_const,Finset.card_range,nsmul_eq_mul] using Finset.sum_le_sum hi

theorem integrable_spliceInformation {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {q : Ω → (ι → ℝ) → ℝ} (S : Set ι)
    (hq : UnitLikelihood (Function.uncurry q)) :
    Integrable (fun w => spliceInformation S (q w)) P := by
  have hh : UnitLikelihood (Function.uncurry (fun w => spliceAverage S (q w))) :=
    ⟨measurable_spliceAverage hq.1 S,fun z =>
      (spliceAverage_unit S (q := q z.1)
        ⟨hq.1.comp measurable_prodMk_left,fun y => hq.2 (z.1,y)⟩).2 z.2⟩
  exact integrable_slice_information hh

end FPP3
