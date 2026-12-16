module

public import FPP3.Slots.CutList
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The reference mass of the occupied prefixes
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
theorem CutList.pairwise (j : Fin N) : Pairwise (Function.onFun Disjoint (r.cell j)) :=
  fun _ _ h => disjoint_left.mpr fun _ hx hy => h (r.unique hx hy)

omit [Fintype ι] [IsProbabilityMeasure P] in
theorem CutList.iUnion (j : Fin N) : (⋃ i, r.cell j i) = r.domain :=
  Set.ext fun x => mem_iUnion.trans
    ⟨fun ⟨i,h⟩ => r.sub j i h,r.cover j x⟩

theorem CutList.eval_meas (j : Fin N) (hf : Measurable f) :
    Measurable[r.past j] (r.eval j f) := by
  refine r.past_meas (Finset.measurable_fun_sum _ fun i _ =>
    ((r.cut i).avg_meas (hf.indicator (r.cells j i))).indicator (r.cells j i)) ?_
  intro i x hx y hy he
  rw [r.eval_at hx,r.eval_at hy]
  exact (r.cut i).avg_keeps he _

theorem CutList.density_pos (j : Fin N) :
    ∀ᵐ x ∂P.restrict r.domain, 0 < r.density j x := by
  rw [ae_restrict_iff' r.meas]
  filter_upwards [ae_all_iff.mpr fun i => (r.cut i).mass_pos (r.cells j i)] with x he hx
  obtain ⟨i,hi⟩ := r.cover j x hx
  rw [r.density_at hi]
  exact he i hi

theorem CutList.density_le (j : Fin N) :
    ∀ᵐ x ∂P.restrict r.domain, r.density j x ≤ 1 := by
  filter_upwards [ae_restrict_mem r.meas] with x hx
  obtain ⟨i,hi⟩ := r.cover j x hx
  rw [r.density_at hi]
  exact ((r.cut i).mass_range (r.cells j i) x).2

noncomputable def CutList.capacity (j : Fin N) : ℝ :=
  ∑ i, P.real {x | 0 < (r.cut i).mass (r.cell j i) x}

omit [IsProbabilityMeasure P] in
theorem CutList.capacity_nonneg (j : Fin N) : 0 ≤ r.capacity j :=
  Finset.sum_nonneg fun _ _ => measureReal_nonneg

theorem CutList.inv_density (j : Fin N) :
    Integrable (fun x => (r.density j x)⁻¹) (P.restrict r.domain) ∧
    (∫ x in r.domain, (r.density j x)⁻¹ ∂P) = r.capacity j := by
  have he (i : ι) : EqOn (fun x => (r.density j x)⁻¹)
      (fun x => ((r.cut i).mass (r.cell j i) x)⁻¹) (r.cell j i) :=
    fun _ hx => congrArg Inv.inv (r.density_at hx)
  have hi (i : ι) := (integrableOn_congr_fun (μ := P) (he i) (r.cells j i)).mpr
    ((r.cut i).mass_inv (r.cells j i)).1
  constructor
  · have hh := integrableOn_finset_iUnion (s := Finset.univ) (t := r.cell j) |>.mpr
      (fun i _ => hi i)
    simp only [Finset.mem_univ, Set.iUnion_true, r.iUnion] at hh
    exact hh
  rw [← r.iUnion j, integral_iUnion_fintype (r.cells j) (r.pairwise j) hi]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [setIntegral_congr_fun (r.cells j i) (he i)]
  exact ((r.cut i).mass_inv (r.cells j i)).2

theorem CutList.total_capacity : ∑ j, r.capacity j ≤ Fintype.card ι := by
  unfold CutList.capacity
  rw [Finset.sum_comm]
  refine le_trans (Finset.sum_le_sum (g := fun _ => (1:ℝ)) fun i _ => ?_) (by simp)
  exact (r.cut i).sum_mass_le (fun j => r.cell j i) (fun j => r.cells j i)
    (fun _ _ _ hx _ hy h => r.ordinal hx hy h)

noncomputable def CutList.records (h : ∀ j, r.capacity j ≤ H) :
    RelayRecords (P.restrict r.domain) N H where
  past := r.past
  le := r.past_le
  mono := r.past_mono
  density := r.density
  meas j := r.eval_meas j measurable_const
  pos := r.density_pos
  bounded := r.density_le
  integrable j := (r.inv_density j).1
  mass j := (r.inv_density j).2.trans_le (h j)

end FPP3
