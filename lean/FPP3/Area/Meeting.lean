module

public import FPP3.Directed.UniqueGeodesic
public import FPP3.Directed.Reversible
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Positions on geodesics as Borel functions of the field
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

theorem measurableSet_has_contact {E : Type*} [MetricSpace E] [ProperSpace E]
    [Zero E] {P : RealField → E → Prop} (h : IsClosed {p : RealField × E | P p.1 p.2}) :
    MeasurableSet {X | ∃ z, P X z} := by
  let A (n : ℕ) := {X | ∃ z ∈ closedBall (0 : E) (n : ℝ), P X z}
  have he : {X | ∃ z, P X z} = ⋃ n : ℕ, A n := by
    ext X
    rw [Set.mem_iUnion]
    constructor
    · rintro ⟨z,hz⟩
      obtain ⟨n,hn⟩ := exists_nat_ge (dist z 0)
      exact ⟨n,z,hn,hz⟩
    · rintro ⟨n,z,_,hz⟩
      exact ⟨z,hz⟩
  rw [he]
  refine MeasurableSet.iUnion fun n => IsClosed.measurableSet ?_
  let K := closedBall (0 : E) (n : ℝ)
  let f (p : RealField × K) : RealField × E := (p.1,p.2.val)
  have hc : Continuous f := continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd)
  have hb : A n = Prod.fst '' (f ⁻¹' {p | P p.1 p.2}) := by
    ext X
    constructor
    · rintro ⟨z,hz,he⟩
      exact ⟨(X,⟨z,hz⟩),he,rfl⟩
    · rintro ⟨⟨Y,z⟩,hp,rfl⟩
      exact ⟨_,z.property,hp⟩
  rw [hb]
  exact isClosedMap_fst_of_compactSpace _ (h.preimage hc)

theorem measurableSet_one_contact {P : RealField → BraidSpace → Prop}
    (h : IsClosed {p : RealField × BraidSpace | P p.1 p.2}) :
    MeasurableSet {X | ∃! z, P X z} := by
  let A (n : ℕ) := {X | ∃ p : BraidPair, P X p.1 ∧ P X p.2 ∧ (n:ℝ) * dist p.1 p.2 ≥ 1}
  have hm (n : ℕ) : MeasurableSet (A n) :=
    measurableSet_has_contact ((h.preimage
      (continuous_fst.prodMk continuous_snd.fst)).inter
        ((h.preimage (continuous_fst.prodMk continuous_snd.snd)).inter
          (isClosed_le continuous_const (continuous_const.mul
            (continuous_snd.fst.dist continuous_snd.snd)))))
  have he : {X | ∃! z, P X z} = {X | ∃ z, P X z} \ ⋃ n, A n := by
    ext X
    rw [Set.mem_sdiff,Set.mem_iUnion]
    constructor
    · intro hu
      refine ⟨ExistsUnique.exists hu,?_⟩
      rintro ⟨n,⟨z,w⟩,hz,hw,hn⟩
      change 1 ≤ (n:ℝ) * dist z w at hn
      have he : z = w := ExistsUnique.unique hu hz hw
      rw [he,dist_self,mul_zero] at hn
      exact zero_lt_one.not_ge hn
    · rintro ⟨⟨z,hz⟩,hh⟩
      refine ⟨z,hz,fun w hw => ?_⟩
      by_contra hn
      have hd := dist_pos.mpr hn
      obtain ⟨n,he⟩ := exists_nat_ge (1 / dist w z)
      exact hh ⟨n,(w,z),hw,hz,(div_le_iff₀ hd).mp he⟩
  rw [he]
  exact (measurableSet_has_contact h).diff (MeasurableSet.iUnion hm)

noncomputable def contactChoice (P : RealField → BraidSpace → Prop)
    (X : RealField) : BraidSpace := by
  classical
  exact if h : ∃! z, P X z then h.choose else 0

theorem contactChoice_measurable {P : RealField → BraidSpace → Prop}
    (h : IsClosed {p : RealField × BraidSpace | P p.1 p.2}) :
    Measurable (contactChoice P) := by
  classical
  apply measurable_of_isClosed
  intro S hS
  have he : contactChoice P ⁻¹' S = {X | ∃! z, P X z}.ite
      {X | ∃ z, P X z ∧ z ∈ S} ((fun _ => (0 : BraidSpace)) ⁻¹' S) := by
    ext X
    simp only [mem_preimage,Set.ite,mem_union,mem_inter_iff,mem_ofPred_eq,
      contactChoice]
    split_ifs with hu
    · simpa [hu] using show hu.choose ∈ S ↔ ∃ z, P X z ∧ z ∈ S from
        ⟨fun hz => ⟨_,hu.choose_spec.1,hz⟩,
          fun ⟨w,hw,hs⟩ => hu.choose_spec.2 w hw ▸ hs⟩
    · simp [hu]
  rw [he]
  exact (measurableSet_one_contact h).ite
    (measurableSet_has_contact (h.inter (hS.preimage continuous_snd)))
    (measurable_const hS.measurableSet)

end FPP3
