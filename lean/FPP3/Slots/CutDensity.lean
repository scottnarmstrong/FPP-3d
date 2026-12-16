module

public import FPP3.Slots.CutReference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional weights as probabilities of fresh continuations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

variable [Fintype ι] [IsProbabilityMeasure P] (r : CutList P N ι)

omit [Fintype ι] [IsProbabilityMeasure P] in
theorem CutList.cell_bound (hf : RelayBound (P.restrict r.domain) f 1) (j : Fin N) (i : ι) :
    RelayBound P ((r.cell j i).indicator f) 1 := by
  refine ⟨hf.meas.indicator (r.cells j i),?_⟩
  filter_upwards [(ae_restrict_iff' r.meas).mp hf.bounds] with x hx
  by_cases h : x ∈ r.cell j i
  · rw [indicator_of_mem h]; exact hx (r.sub j i h)
  rw [indicator_of_notMem h]
  exact ⟨le_rfl,zero_le_one⟩

theorem CutList.eval_bound (hf : RelayBound (P.restrict r.domain) f 1) (j : Fin N) :
    RelayBound (P.restrict r.domain) (r.eval j f) 1 := by
  refine ⟨(r.eval_meas j hf.meas).mono (r.past_le j) le_rfl,?_⟩
  rw [ae_restrict_iff' r.meas]
  filter_upwards [ae_all_iff.mpr fun i => ((r.cut i).avg_bound
    (r.cell_bound hf j i)).bounds] with x he hx
  obtain ⟨i,hi⟩ := r.cover j x hx
  rw [r.eval_at hi]
  exact he i

omit [IsProbabilityMeasure P] in
theorem CutList.split_integral (j : Fin N) (hS : MeasurableSet S)
    (hf : Integrable f (P.restrict r.domain)) :
    (∫ x in S, f x ∂P.restrict r.domain) =
      ∑ i, ∫ x in r.cell j i ∩ S, f x ∂P := by
  have he : S ∩ r.domain = ⋃ i, r.cell j i ∩ S := by
    rw [← Set.iUnion_inter,r.iUnion,inter_comm]
  rw [Measure.restrict_restrict hS, he]
  exact integral_iUnion_fintype (fun i => (r.cells j i).inter hS)
    (fun _ _ h => (r.pairwise j h).mono inter_subset_left inter_subset_left)
    (fun i => (show IntegrableOn f r.domain P from hf).mono_set
      (inter_subset_left.trans (r.sub j i)))

theorem CutList.weight (h : ∀ j, r.capacity j ≤ H) (j : Fin N)
    (hf : RelayBound (P.restrict r.domain) f 1) :
    r.eval j f =ᵐ[P.restrict r.domain] (r.records h).weight j f := by
  have hi := (r.eval_bound hf j).integrable
  refine (r.records h).ae_eq_weight j hf.integrable hi
    (r.eval_meas j hf.meas).aestronglyMeasurable ?_
  intro S hs
  have hm := r.past_le j S hs
  rw [r.split_integral j hm hi, r.split_integral (f := fun ω => (r.records h).density j ω * f ω) j hm
    ((r.records h).integrable_density_mul j hf.integrable)]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hh := (r.cells j i).inter hm
  refine (setIntegral_congr_fun hh (fun x hx => r.eval_at hx.1 f)).trans ?_
  have ht := (r.cut i).class_identity (r.cells j i) hm (hs.2 i)
    (r.cell_bound hf j i)
  rw [indicator_indicator,inter_self] at ht
  refine ht.trans (setIntegral_congr_fun hh ?_)
  intro x hx
  change _ * (r.cell j i).indicator f x = r.density j x * f x
  rw [r.density_at hx.1,indicator_of_mem hx.1]

theorem CutList.weight_cell (h : ∀ j, r.capacity j ≤ H) (j : Fin N)
    (hf : RelayBound (P.restrict r.domain) f 1) :
    ∀ᵐ x ∂P, ∀ i, x ∈ r.cell j i → (r.records h).weight j f x =
      (r.cut i).avg ((r.cell j i).indicator f) x := by
  filter_upwards [(ae_restrict_iff' r.meas).mp (r.weight h j hf)] with x hx i hxi
  exact (hx (r.sub j i hxi)).symm.trans (r.eval_at hxi f)

end FPP3
