module

public import FPP3.Area.Meeting
public import FPP3.Directed.SiteGain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Deviation from the chord of a unit geodesic
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- A displacement is measured from the line from x to the origin. -/
def IsOffset (t : ℝ) (x : BraidSpace) (X : RealField) (z : BraidSpace) : Prop :=
  OptimalSplit X 0 t 1 x (z + (1-t) • x) 0

/-- At exceptional fields, use displacement zero if there is no unique split. -/
noncomputable def cutOffset (t : ℝ) (x : BraidSpace) : RealField → BraidSpace :=
  contactChoice (IsOffset t x)

noncomputable def cutPoint (t : ℝ) (x : BraidSpace) (X : RealField) : BraidSpace :=
  cutOffset t x X + (1-t) • x

theorem cutOffset_measurable (hs : 0 < t) (ht : t < 1) (x : BraidSpace) :
    Measurable (cutOffset t x) := by
  apply contactChoice_measurable
  simp only [IsOffset,OptimalSplit,realCost_apply _ hs,realCost_apply _ ht,
    realCost_apply _ (hs.trans ht)]
  have hc : Continuous (fun p : RealField × BraidSpace => p.2 + (1-t) • x) :=
    continuous_snd.add continuous_const
  exact isClosed_eq (continuous_fst.eval_const _) ((continuous_fst.eval
    ((continuous_const.prodMk (continuous_const.prodMk hc)).subtype_mk _)).add
      (continuous_fst.eval (((continuous_const.prodMk hc).prodMk continuous_const).subtype_mk _)))

theorem cutPoint_measurable (hs : 0 < t) (ht : t < 1) (x : BraidSpace) :
    Measurable (cutPoint t x) :=
  (cutOffset_measurable hs ht x).add_const _

theorem isOffset_unique (hu : ∃! z, OptimalSplit X 0 t 1 x z 0) :
    ∃! z, IsOffset t x X z := by
  obtain ⟨z,hz,hu⟩ := hu
  refine ⟨z-(1-t) • x,?_,?_⟩
  · simpa only [IsOffset,sub_add_cancel] using hz
  · exact fun w hw => eq_sub_of_add_eq (hu _ hw)

theorem DirectedLaw.cutPoint (hd : DirectedLaw ν) (hs : 0 < t) (ht : t < 1)
    (x : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField), OptimalSplit X 0 t 1 x (FPP3.cutPoint t x X) 0 ∧
      ∀ z, OptimalSplit X 0 t 1 x z 0 → z = FPP3.cutPoint t x X := by
  filter_upwards [hd.unique_split hs ht x 0] with X hu
  have hc := isOffset_unique (X := X) (x := x) (t := t) hu
  have he : IsOffset t x X (cutOffset t x X) := by
    rw [cutOffset,contactChoice,dite_eq_left hc]
    exact hc.choose_spec.1
  exact ⟨he,fun _ hz => hu.unique hz he⟩

end FPP3
