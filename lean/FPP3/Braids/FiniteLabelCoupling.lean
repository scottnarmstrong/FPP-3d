module

public import FPP3.Braids.RealAllocation
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.Probability.ConditionalProbability
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Couplings of probability laws under finite label constraints
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E F I J : Type*} [MeasurableSpace E] [MeasurableSpace F]
    {P : Measure E} {Q : Measure F} {A : E → I} {B : F → J}
    {N : I → Finset J}

theorem sum_label_mass [IsFiniteMeasure P] (hA : ∀ i, MeasurableSet {x | A x = i}) (S : Finset I) :
    ∑ i ∈ S, P.real {x | A x = i} = P.real {x | A x ∈ S} := by
  have he : {x | A x ∈ S} = ⋃ i ∈ S, {x | A x = i} := by
    ext x
    simp
  rw [he]
  refine (measureReal_biUnion_finset (s := S) (f := fun i => {x | A x = i}) ?_
    (fun i _ => hA i)).symm
  intro i _ j _ h
  exact disjoint_left.mpr fun x hi hj => h (Eq.trans (Eq.symm hi) hj)

theorem sum_label_one [Fintype I] [IsProbabilityMeasure P] (hA : ∀ i, MeasurableSet {x | A x = i}) :
    ∑ i, P.real {x | A x = i} = 1 := by
  rw [sum_label_mass hA]
  simp

theorem label_allocation [Fintype I] [Fintype J] [DecidableEq J]
    [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    (hA : ∀ i, MeasurableSet {x | A x = i}) (hB : ∀ j, MeasurableSet {y | B y = j})
    (h : ∀ S : Finset I, P.real {x | A x ∈ S} ≤ Q.real {y | B y ∈ S.biUnion N}) :
    ∃ T : I → J → ℝ≥0∞, (∀ i, ∑ j, T i j = P {x | A x = i}) ∧
      (∀ j, ∑ i, T i j = Q {y | B y = j}) ∧ (∀ i j, j ∉ N i → T i j = 0) := by
  classical
  have hh (S : Finset I) : ∑ i ∈ S, P.real {x | A x = i} ≤
      ∑ j ∈ S.biUnion N, Q.real {y | B y = j} := by
    rw [sum_label_mass hA,sum_label_mass hB]
    exact h S
  obtain ⟨T,ht,hr,hc,hz⟩ := balanced_allocation
    (p := fun i => P.real {x | A x = i}) (q := fun j => Q.real {y | B y = j})
    (N := N) (fun _ => measureReal_nonneg) (fun _ => measureReal_nonneg) hh
    ((sum_label_one hA).trans (sum_label_one hB).symm)
  refine ⟨fun i j => ENNReal.ofReal (T i j),?_,?_,?_⟩
  · intro i
    rw [← ENNReal.ofReal_sum_of_nonneg (fun j _ => ht i j),hr,measureReal_def,
      ENNReal.ofReal_toReal (measure_ne_top _ _)]
  · intro j
    rw [← ENNReal.ofReal_sum_of_nonneg (fun i _ => ht i j),hc,measureReal_def,
      ENNReal.ofReal_toReal (measure_ne_top _ _)]
  · intro i j hj
    change ENNReal.ofReal (T i j) = 0
    rw [hz i j hj,ENNReal.ofReal_zero]

noncomputable def labelLaw (P : Measure E) (A : E → I) (i : I) : Measure E :=
  if P {x | A x = i} = 0 then P else P[|{x | A x = i}]

theorem labelLaw_probability [IsProbabilityMeasure P] (A : E → I) (i : I) :
    IsProbabilityMeasure (labelLaw P A i) := by
  unfold labelLaw
  split
  · infer_instance
  · exact cond_isProbabilityMeasure (by assumption)

theorem labelLaw_mass [IsProbabilityMeasure P] (hA : ∀ i, MeasurableSet {x | A x = i}) (i : I) (U : Set E) :
    P {x | A x = i} * labelLaw P A i U = P ({x | A x = i} ∩ U) := by
  unfold labelLaw
  split
  · next h => rw [h,zero_mul,measure_mono_null inter_subset_left h]
  · rw [mul_comm,cond_mul_eq_inter (hA i)]

theorem labelLaw_supported [IsProbabilityMeasure P] {i : I}
    (hA : ∀ i, MeasurableSet {x | A x = i})
    (hi : P {x | A x = i} ≠ 0) : ∀ᵐ x ∂labelLaw P A i, A x = i := by
  have hc := labelLaw_probability (P := P) A i
  change {x | A x = i} ∈ ae (labelLaw P A i)
  rw [mem_ae_iff_prob_eq_one (hA i)]
  rw [labelLaw,ite_eq_right hi]
  exact cond_apply_self hi (measure_ne_top _ _)

theorem labelLaw_total [Fintype I] [IsProbabilityMeasure P]
    (hA : ∀ i, MeasurableSet {x | A x = i}) {U : Set E} (hU : MeasurableSet U) :
    ∑ i, P {x | A x = i} * labelLaw P A i U = P U := by
  simp only [labelLaw_mass hA]
  have he : (⋃ i, {x | A x = i} ∩ U) = U := by
    ext x
    simp
  have hd : Pairwise (Function.onFun Disjoint (fun i => {x | A x = i} ∩ U)) :=
    fun _ _ h => disjoint_left.mpr fun x hi hj => h (Eq.trans (Eq.symm hi.1) hj.1)
  have hh := measure_iUnion (μ := P) hd (fun i => (hA i).inter hU)
  rw [he,tsum_fintype] at hh
  exact hh.symm

end FPP3

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E F I J : Type*} [MeasurableSpace E] [MeasurableSpace F]
    {P : Measure E} {Q : Measure F} {A : E → I} {B : F → J}
    {N : I → Finset J}
variable {T : I → J → ℝ≥0∞}
variable [Fintype I] [Fintype J] [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

noncomputable def labelCoupling (P : Measure E) (Q : Measure F)
    (A : E → I) (B : F → J) (T : I → J → ℝ≥0∞) : Measure (E × F) :=
  Measure.sum fun i => Measure.sum fun j =>
    T i j • ((labelLaw P A i).prod (labelLaw Q B j))

omit [IsProbabilityMeasure P] [IsProbabilityMeasure Q] in
theorem labelCoupling_apply (P : Measure E) (Q : Measure F)
    (A : E → I) (B : F → J) (T : I → J → ℝ≥0∞) (D : Set (E × F)) :
    labelCoupling P Q A B T D =
      ∑ i, ∑ j, T i j * ((labelLaw P A i).prod (labelLaw Q B j)) D := by
  simp only [labelCoupling,Measure.sum_apply_of_countable,tsum_fintype,Measure.smul_apply,
    smul_eq_mul]

theorem labelCoupling_fst (hA : ∀ i, MeasurableSet {x | A x = i}) (B : F → J)
    (hr : ∀ i, ∑ j, T i j = P {x | A x = i}) :
    MeasurePreserving Prod.fst (labelCoupling P Q A B T) P := by
  refine ⟨measurable_fst,?_⟩
  ext U hU
  have he : Prod.fst ⁻¹' U = U ×ˢ (univ : Set F) := by ext; simp
  rw [Measure.map_apply measurable_fst hU,he,labelCoupling_apply]
  refine Eq.trans ?_ (labelLaw_total hA hU)
  apply Finset.sum_congr rfl
  intro i _
  rw [← hr,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j _
  let : IsProbabilityMeasure (labelLaw Q B j) := labelLaw_probability B j
  rw [Measure.prod_prod,measure_univ,mul_one]

theorem labelCoupling_snd (A : E → I) (hB : ∀ j, MeasurableSet {y | B y = j})
    (hc : ∀ j, ∑ i, T i j = Q {y | B y = j}) :
    MeasurePreserving Prod.snd (labelCoupling P Q A B T) Q := by
  refine ⟨measurable_snd,?_⟩
  ext U hU
  have he : Prod.snd ⁻¹' U = (univ : Set E) ×ˢ U := by ext; simp
  rw [Measure.map_apply measurable_snd hU,he,labelCoupling_apply,Finset.sum_comm]
  refine Eq.trans ?_ (labelLaw_total hB hU)
  apply Finset.sum_congr rfl
  intro j _
  rw [← hc,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  let : IsProbabilityMeasure (labelLaw Q B j) := labelLaw_probability B j
  let : IsProbabilityMeasure (labelLaw P A i) := labelLaw_probability A i
  rw [Measure.prod_prod,measure_univ,one_mul]

theorem labelCoupling_supported (hA : ∀ i, MeasurableSet {x | A x = i}) (hB : ∀ j, MeasurableSet {y | B y = j})
    (hr : ∀ i, ∑ j, T i j = P {x | A x = i})
    (hc : ∀ j, ∑ i, T i j = Q {y | B y = j})
    (hz : ∀ i j, j ∉ N i → T i j = 0) :
    ∀ᵐ z ∂labelCoupling P Q A B T, B z.2 ∈ N (A z.1) := by
  rw [ae_iff,labelCoupling_apply]
  refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
  by_cases ht : T i j = 0
  · rw [ht,zero_mul]
  have hi : P {x | A x = i} ≠ 0 := by
    rw [← hr]
    exact (lt_of_lt_of_le (pos_iff_ne_zero.mpr ht)
      (Finset.single_le_sum (f := T i) (fun _ _ => zero_le) (Finset.mem_univ j))).ne'
  have hj : Q {y | B y = j} ≠ 0 := by
    rw [← hc]
    exact (lt_of_lt_of_le (pos_iff_ne_zero.mpr ht)
      (Finset.single_le_sum (f := fun i => T i j)
        (fun _ _ => zero_le) (Finset.mem_univ i))).ne'
  let : IsProbabilityMeasure (labelLaw Q B j) := labelLaw_probability B j
  have he : ∀ᵐ z ∂((labelLaw P A i).prod (labelLaw Q B j)), B z.2 ∈ N (A z.1) := by
    filter_upwards [Measure.quasiMeasurePreserving_fst.ae (labelLaw_supported hA hi),
      Measure.quasiMeasurePreserving_snd.ae (labelLaw_supported hB hj)] with z hx hy
    rw [hx,hy]
    exact Classical.byContradiction fun h => ht (hz i j h)
  rw [ae_iff.mp he,mul_zero]

theorem finite_label_coupling [DecidableEq J]
    (hA : ∀ i, MeasurableSet {x | A x = i}) (hB : ∀ j, MeasurableSet {y | B y = j})
    (h : ∀ S : Finset I, P.real {x | A x ∈ S} ≤ Q.real {y | B y ∈ S.biUnion N}) :
    ∃ R : ProbabilityMeasure (E × F), MeasurePreserving Prod.fst (R : Measure (E × F)) P ∧
      MeasurePreserving Prod.snd (R : Measure (E × F)) Q ∧
      ∀ᵐ z ∂(R : Measure (E × F)), B z.2 ∈ N (A z.1) := by
  obtain ⟨T,hr,hc,hz⟩ := label_allocation hA hB h
  have hf := labelCoupling_fst (Q := Q) hA B hr
  have hs := labelCoupling_snd (P := P) A hB hc
  have hp : IsProbabilityMeasure (labelCoupling P Q A B T) := by
    apply (Measure.isProbabilityMeasure_map_iff hf.measurable.aemeasurable).mp
    rw [hf.map_eq]
    infer_instance
  exact ⟨⟨_,hp⟩,hf,hs,labelCoupling_supported hA hB hr hc hz⟩

end FPP3
