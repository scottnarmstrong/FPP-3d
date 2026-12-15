module

public import FPP3.Braids.CompactObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Borel real infima from measurable threshold tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


variable {Ω : Type*} [MeasurableSpace Ω] {U : Ω → Set ℝ}

theorem measurable_threshold_hits (h : ∀ t : ℝ, MeasurableSet {ω | ∃ v ∈ U ω, v ≤ t}) (t : ℝ) :
    MeasurableSet {ω | ∃ v ∈ U ω, v < t} := by
  have he : {ω | ∃ v ∈ U ω, v < t} =
      ⋃ r : {r : ℚ // (r:ℝ) < t}, {ω | ∃ v ∈ U ω, v ≤ (r.val:ℝ)} := by
    ext ω
    rw [mem_iUnion]
    constructor
    · rintro ⟨v,hv,ht⟩
      obtain ⟨r,h₁,h₂⟩ := exists_rat_btwn ht
      exact ⟨⟨r,h₂⟩,v,hv,h₁.le⟩
    rintro ⟨r,v,hv,hr⟩
    exact ⟨v,hv,hr.trans_lt r.property⟩
  rw [he]
  exact MeasurableSet.iUnion fun _ => h _

theorem measurable_feasible (h : ∀ t : ℝ, MeasurableSet {ω | ∃ v ∈ U ω, v ≤ t}) :
    MeasurableSet {ω | (U ω).Nonempty ∧ BddBelow (U ω)} := by
  have hn : {ω | (U ω).Nonempty} = ⋃ n : ℕ, {ω | ∃ v ∈ U ω, v ≤ (n:ℝ)} := by
    ext ω
    rw [mem_iUnion]
    constructor
    · rintro ⟨v,hv⟩
      obtain ⟨n,hn⟩ := exists_nat_gt v
      exact ⟨n,v,hv,hn.le⟩
    rintro ⟨n,v,hv,_⟩
    exact ⟨v,hv⟩
  have hb : {ω | BddBelow (U ω)} =
      ⋃ n : ℕ, {ω | ∃ v ∈ U ω, v ≤ -(n:ℝ)}ᶜ := by
    ext ω
    rw [mem_iUnion]
    constructor
    · rintro ⟨r,hr⟩
      obtain ⟨n,hn⟩ := exists_nat_gt (-r)
      refine ⟨n,fun ⟨v,hv,hle⟩ => ?_⟩
      linarith [hr hv]
    rintro ⟨n,hn⟩
    exact ⟨-(n:ℝ),fun v hv => (lt_of_not_ge (fun h => hn ⟨v,hv,h⟩)).le⟩
  change MeasurableSet ({ω | (U ω).Nonempty} ∩ {ω | BddBelow (U ω)})
  rw [hn,hb]
  exact (MeasurableSet.iUnion fun _ => h _).inter
    (MeasurableSet.iUnion fun _ => (h _).compl)

theorem measurable_real_infimum (h : ∀ t : ℝ, MeasurableSet {ω | ∃ v ∈ U ω, v ≤ t}) :
    Measurable (fun ω => sInf (U ω)) := by
  let A := {ω | (U ω).Nonempty ∧ BddBelow (U ω)}
  have hm : MeasurableSet A := measurable_feasible h
  refine measurable_of_Iio fun t => ?_
  have he : (fun ω => sInf (U ω)) ⁻¹' Iio t =
      (A ∩ {ω | ∃ v ∈ U ω, v < t}) ∪ (Aᶜ ∩ {_ω : Ω | sInf (∅ : Set ℝ) < t}) := by
    ext ω
    by_cases hw : ω ∈ A
    · simp only [mem_preimage,mem_Iio,mem_union,mem_inter_iff,mem_compl_iff,hw,
        mem_ofPred_eq,true_and,not_true,false_and,or_false]
      exact ⟨fun h => exists_lt_of_csInf_lt hw.1 h,
        fun ⟨_,hv,hle⟩ => lt_of_le_of_lt (csInf_le hw.2 hv) hle⟩
    have hu : sInf (U ω) = sInf (∅ : Set ℝ) := by
      by_cases hn : (U ω).Nonempty
      · exact csInf_of_not_bddBelow (fun hb => hw ⟨hn,hb⟩)
      rw [not_nonempty_iff_eq_empty.mp hn]
    simp only [mem_preimage,mem_Iio,mem_union,mem_inter_iff,mem_compl_iff,hw,
      mem_ofPred_eq,hu,false_and,not_false_eq_true,true_and,false_or]
  rw [he]
  exact (hm.inter (measurable_threshold_hits h t)).union (hm.compl.inter
    (measurableSet_lt measurable_const measurable_const))

end FPP3
