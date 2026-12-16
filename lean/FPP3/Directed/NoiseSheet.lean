module

public import FPP3.Directed.DirectedLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Independent noise sheets on adjacent intervals
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

/-- A two-point sheet with the deterministic kinetic cost removed. -/
noncomputable def noiseSheet (h : s < t) (X : RealField) : BraidSlice :=
  (X - chordKinetic).comp
    ⟨fun z => ⟨((s,z.1),(t,z.2)),h⟩,
      ((continuous_const.prodMk continuous_fst).prodMk
        (continuous_const.prodMk continuous_snd)).subtype_mk _⟩

theorem noiseSheet_apply (h : s < t) (X : RealField) (x y : BraidSpace) :
    noiseSheet h X (x,y) = realCost X s t x y - kinetic (t-s) x y := by
  rw [realCost_apply X h]
  rfl

theorem noiseSheet_measurable (h : s < t) : Measurable (noiseSheet h) := by
  apply ContinuousMap.measurable_iff_eval.mpr
  intro z
  exact (continuous_eval_const (⟨((s,z.1),(t,z.2)),h⟩ : RealChord)).measurable.sub measurable_const

theorem noiseSheet_visible (h : s < t) :
    Measurable[MeasurableSpace.comap (slabValues s t) inferInstance] (noiseSheet h) := by
  let : MeasurableSpace RealField := MeasurableSpace.comap (slabValues s t) inferInstance
  have hm : Measurable (slabValues s t) := Measurable.of_comap_le le_rfl
  refine ContinuousMap.measurable_iff_eval.mpr ?_
  rintro ⟨x,y⟩
  let z : RealChord := ⟨((s,x),(t,y)),h⟩
  have he (X) : noiseSheet h X (x,y) = slabValues s t X z - kinetic (t-s) x y := by
    rw [noiseSheet_apply,realCost_apply X h]
    simp [slabValues,z]
  simp only [he]
  exact ((measurable_pi_apply z).comp hm).sub measurable_const

theorem DirectedLaw.adjacent (h : DirectedLaw ν) (s t u : ℝ) :
    IndepFun (slabValues s t) (slabValues t u) (ν : Measure RealField) := by
  let l : Bool → ℝ := fun i => if i then t else s
  let r : Bool → ℝ := fun i => if i then u else t
  have hd : Disjoint (Ioo s t) (Ioo t u) :=
    Set.disjoint_left.mpr fun _ hp hq => hp.2.not_ge hq.1.le
  have hp : Pairwise (Function.onFun Disjoint fun i => Ioo (l i) (r i)) := by
    intro i j hij
    cases i <;> cases j
    · exact (hij rfl).elim
    · exact hd
    · exact hd.symm
    · exact (hij rfl).elim
  exact (h.independent Bool l r hp).indepFun (show false ≠ true by decide)

theorem DirectedLaw.independent_sheets (h : DirectedLaw ν) (hs : s < t) (ht : t < u) :
    IndepFun (noiseSheet hs) (noiseSheet ht) (ν : Measure RealField) := by
  apply indepFun_iff_measure_inter_preimage_eq_mul.mpr
  intro U W hU hW
  obtain ⟨C,hC,hc⟩ := noiseSheet_visible hs hU
  obtain ⟨D,hD,hd⟩ := noiseSheet_visible ht hW
  rw [← hc,← hd]
  exact (h.adjacent s t u).measure_inter_preimage_eq_mul C D hC hD

end FPP3
