module

public import FPP3.Braids.AssociationLimit
public import FPP3.Braids.ProbabilitySubsequence
public import FPP3.Braids.ThresholdCoupling
public import Mathlib.MeasureTheory.Measure.Portmanteau
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.MeasureTheory.Measure.RegularityCompacts
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Ordered coupling by compactness of the fixed-marginal set
-/

public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E ι : Type*} [MeasurableSpace E]
    {P Q : Measure E} {G : E → ι → ℝ} {S : Set E}
variable [TopologicalSpace E] [PolishSpace E] [BorelSpace E]
    {R : ℕ → ProbabilityMeasure (E × E)} {V : ProbabilityMeasure (E × E)}
variable [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

theorem fixed_marginals_tight (hf : ∀ n, MeasurePreserving Prod.fst (R n : Measure (E × E)) P)
    (hs : ∀ n, MeasurePreserving Prod.snd (R n : Measure (E × E)) Q) :
    IsTightMeasureSet (range fun n => (R n : Measure (E × E))) := by
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ε hε
  obtain ⟨K,hK,hk⟩ := isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mp
    (isTightMeasureSet_singleton (μ := P)) (ε/2) (ENNReal.half_pos hε.ne')
  obtain ⟨L,hL,hl⟩ := isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mp
    (isTightMeasureSet_singleton (μ := Q)) (ε/2) (ENNReal.half_pos hε.ne')
  refine ⟨_,hK.prod hL,?_⟩
  rintro _ ⟨n,rfl⟩
  have he : (K ×ˢ L)ᶜ ⊆ Prod.fst ⁻¹' Kᶜ ∪ Prod.snd ⁻¹' Lᶜ := by
    intro z hz
    by_cases h : z.1 ∈ K
    · exact Or.inr fun h' => hz ⟨h,h'⟩
    · exact Or.inl h
  refine (measure_mono he).trans ((measure_union_le _ _).trans ?_)
  rw [(hf n).measure_preimage hK.isClosed.measurableSet.compl.nullMeasurableSet,
    (hs n).measure_preimage hL.isClosed.measurableSet.compl.nullMeasurableSet]
  exact (add_le_add (hk P (mem_singleton _)) (hl Q (mem_singleton _))).trans_eq
    (ENNReal.add_halves _)

theorem fixed_marginals_subsequence (hf : ∀ n, MeasurePreserving Prod.fst (R n : Measure (E × E)) P)
    (hs : ∀ n, MeasurePreserving Prod.snd (R n : Measure (E × E)) Q) :
    ∃ (l : ℕ → ℕ) (V : ProbabilityMeasure (E × E)), StrictMono l ∧
      Tendsto (fun n => R (l n)) atTop (𝓝 V) := by
  have hc : IsCompact (closure (range R)) := by
    apply isCompact_closure_of_isTightMeasureSet
    refine (fixed_marginals_tight hf hs).subset ?_
    rintro _ ⟨_,⟨j,rfl⟩,rfl⟩
    exact ⟨j,rfl⟩
  obtain ⟨V,_,l,hl,hh⟩ := hc.isSeqCompact (fun j => subset_closure (mem_range_self j))
  exact ⟨l,V,hl,hh⟩

omit [IsProbabilityMeasure Q] in
theorem fixed_marginal_limit {g : E × E → E} (hg : Continuous g)
    (h : ∀ n, MeasurePreserving g (R n : Measure (E × E)) P)
    (ht : Tendsto R atTop (𝓝 V)) :
    MeasurePreserving g (V : Measure (E × E)) P := by
  let : T2Space (ProbabilityMeasure E) := ProbabilityMeasure.t2Space _
  let ν : ProbabilityMeasure E := ⟨P,inferInstance⟩
  have he (n : ℕ) : (R n).map g = ν := Subtype.ext (h n).map_eq
  have hh := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht hg
  have hm : V.map g = ν := tendsto_nhds_unique hh
    (tendsto_const_nhds.congr fun n => (he n).symm)
  exact ⟨hg.measurable,congrArg ProbabilityMeasure.toMeasure hm⟩

theorem threshold_limit (hG : Continuous G) (ht : Tendsto R atTop (𝓝 V)) (i : ι) (q : ℚ)
    (h : ∀ᶠ n in atTop, ∀ᵐ z ∂(R n : Measure (E × E)), G z.1 i ≤ (q:ℝ) → G z.2 i ≤ q) :
    ∀ᵐ z ∂(V : Measure (E × E)), G z.1 i < (q:ℝ) → G z.2 i ≤ q := by
  let A := {z : E × E | G z.1 i < (q:ℝ) ∧ (q:ℝ) < G z.2 i}
  have hc := (continuous_apply i).comp hG
  have ha : IsOpen A := (isOpen_lt (hc.comp continuous_fst) continuous_const).inter
    (isOpen_lt continuous_const (hc.comp continuous_snd))
  have hz : (V : Measure (E × E)) A = 0 := by
    refine nonpos_iff_eq_zero.mp ((ProbabilityMeasure.le_liminf_measure_open_of_tendsto ht ha).trans
      (liminf_le_of_frequently_le (Eventually.frequently ?_)))
    filter_upwards [h] with n hn
    refine le_of_eq (measure_mono_null ?_ (ae_iff.mp hn))
    exact fun z hz hh => hz.2.not_ge (hh hz.1.le)
  have ha' : ∀ᵐ z ∂(V : Measure (E × E)), z ∉ A := by
    rw [ae_iff]
    simp only [not_not]
    exact hz
  filter_upwards [ha'] with z h'
  exact fun hx => le_of_not_gt fun hy => h' ⟨hx,hy⟩

theorem ordered_coupling [Countable ι] (hG : Continuous G) (h : ∀ A, MeasurableSet A → LowerObservation G A → P.real A ≤ Q.real A) :
    ∃ V : ProbabilityMeasure (E × E), MeasurePreserving Prod.fst (V : Measure (E × E)) P ∧
      MeasurePreserving Prod.snd (V : Measure (E × E)) Q ∧
      ∀ᵐ z ∂(V : Measure (E × E)), G z.2 ≤ G z.1 := by
  classical
  obtain ⟨u,hu⟩ := Countable.exists_injective_nat (ι × ℚ)
  have he (n : ℕ) : (u ⁻¹' Iic n).Finite := (finite_Iic n).preimage hu.injOn
  let T (n : ℕ) := (he n).toFinset
  choose R hf hs hr using fun n => threshold_coupling hG.measurable h (T n)
  obtain ⟨l,V,hl,ht⟩ := fixed_marginals_subsequence hf hs
  refine ⟨V,fixed_marginal_limit continuous_fst (fun n => hf (l n)) ht,
    fixed_marginal_limit continuous_snd (fun n => hs (l n)) ht,?_⟩
  have hh (i : ι) (q : ℚ) : ∀ᵐ z ∂(V : Measure (E × E)),
      G z.1 i < (q:ℝ) → G z.2 i ≤ q := by
    refine threshold_limit hG ht i q ?_
    filter_upwards [hl.tendsto_atTop.eventually (eventually_ge_atTop (u (i,q)))] with n hn
    filter_upwards [hr (l n)] with z hz
    exact hz (i,q) ((he (l n)).mem_toFinset.mpr hn)
  filter_upwards [ae_all_iff.mpr (fun i => ae_all_iff.mpr (hh i))] with z hz
  intro i
  by_contra! h'
  obtain ⟨q,h₁,h₂⟩ := exists_rat_btwn h'
  exact h₂.not_ge (hz i q h₁)

end FPP3

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E ι : Type*} [MeasurableSpace E]
    {P Q : Measure E} {G : E → ι → ℝ} {A B : Set E}
variable [TopologicalSpace E] [PolishSpace E] [BorelSpace E]
    {R : ℕ → ProbabilityMeasure (E × E)} {V : ProbabilityMeasure (E × E)}
variable [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

omit [TopologicalSpace E] [PolishSpace E] [BorelSpace E] in
theorem condition_order (h : LowerAssociated P G)
    (hA : MeasurableSet A) (ha : LowerObservation G A) (hp : P A ≠ 0) (hB : MeasurableSet B) (hb : LowerObservation G B) :
    P.real B ≤ (P[|A]).real B := by
  have ht := h B A hB hA hb ha
  have he : (P[|A]).real B * P.real A = P.real (B ∩ A) := by
    rw [measureReal_def,measureReal_def,measureReal_def,← ENNReal.toReal_mul,
      cond_mul_eq_inter hA,inter_comm]
  rw [← he] at ht
  exact le_of_mul_le_mul_right ht (ENNReal.toReal_pos hp (measure_ne_top P A))

theorem condition_order_coupling [Countable ι] (hG : Continuous G)
    (h : LowerAssociated P G) (hA : MeasurableSet A) (ha : LowerObservation G A) (hp : P A ≠ 0) :
    ∃ V : ProbabilityMeasure (E × E), MeasurePreserving Prod.fst (V : Measure (E × E)) P ∧
      MeasurePreserving Prod.snd (V : Measure (E × E)) (P[|A]) ∧
      ∀ᵐ z ∂(V : Measure (E × E)), G z.2 ≤ G z.1 := by
  let : IsProbabilityMeasure (P[|A]) := cond_isProbabilityMeasure hp
  exact ordered_coupling hG (fun _ hB hb => condition_order h hA ha hp hB hb)

end FPP3
