module

public import FPP3.Area.Triangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Distinct cut positions force disjoint initial paths
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

def RunsToZero (X : RealField) (x : BraidSpace) (γ : C(ℝ,BraidSpace)) : Prop :=
  γ 0 = x ∧ γ 1 = 0 ∧ RealGeodesic X 0 1 γ

def ApartBeforeCut (t : ℝ) (γ η : C(ℝ,BraidSpace)) : Prop :=
  ∀ s ∈ Icc 0 t, γ s ≠ η s

def ThreeSeparate (t : ℝ) (x y z : BraidSpace) (X : RealField) : Prop :=
  ∃ γ η ζ, RunsToZero X x γ ∧ RunsToZero X y η ∧ RunsToZero X z ζ ∧
    ApartBeforeCut t γ η ∧ ApartBeforeCut t η ζ ∧ ApartBeforeCut t ζ γ

variable {γ η : C(ℝ,BraidSpace)}

theorem RunsToZero.separate (ha : RunsToZero X x γ) (hb : RunsToZero X y η)
    (hu : UniqueOnPath X 0 1 γ) (ht : t < 1) (he : γ t ≠ η t) : ApartBeforeCut t γ η := by
  intro s hs hi
  apply he
  rcases hs.2.eq_or_lt with rfl|hst
  · exact hi
  have hh : OptimalSplit X s t 1 (γ s) (η t) (γ 1) := by
    rw [hi,ha.2.1,← hb.2.1]
    exact hb.2.2 s t 1 hs.1 hst ht le_rfl
  exact (hu s t 1 hs.1 hst ht le_rfl _ hh).symm

theorem planarArea_distinct (he : planarArea x y z ≠ 0) : x ≠ y ∧ y ≠ z ∧ z ≠ x := by
  simp only [planarArea,planarCross,PiLp.sub_apply] at he
  refine ⟨?_,?_,?_⟩ <;> intro hi <;> apply he <;> rw [hi] <;> ring

theorem DirectedLaw.cut_paths (hd : DirectedLaw ν)
    (hs : 0 < t) (ht : t < 1) (x : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField), ∃ γ, RunsToZero X x γ ∧
      UniqueOnPath X 0 1 γ ∧ γ t = FPP3.cutPoint t x X := by
  filter_upwards [hd.regular,hd.unique_contacts 0 1 x 0,hd.cutPoint hs ht x] with X hc hu hp
  obtain ⟨γ,_,_,ha,hb,_,hγ⟩ := hc.2.2 0 1 zero_lt_one x 0
  refine ⟨γ,⟨ha,hb,hγ⟩,hu γ ha hb hγ,hp.2 _ ?_⟩
  have hg := hγ 0 t 1 le_rfl hs ht le_rfl
  rw [ha,hb] at hg
  exact hg

theorem DirectedLaw.cutArea_separate (hd : DirectedLaw ν)
    (hs : 0 < t) (ht : t < 1) (x y z : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField), cutArea t x y z X ≠ 0 → ThreeSeparate t x y z X := by
  filter_upwards [hd.cut_paths hs ht x,hd.cut_paths hs ht y,hd.cut_paths hs ht z]
    with X ⟨γ,hx,ux,ex⟩ ⟨η,hy,uy,ey⟩ ⟨ζ,hz,uz,ez⟩
  intro he
  rw [cutArea,← ex,← ey,← ez] at he
  obtain ⟨h₁,h₂,h₃⟩ := planarArea_distinct he
  exact ⟨γ,η,ζ,hx,hy,hz,hx.separate hy ux ht h₁,hy.separate hz uy ht h₂,
    hz.separate hx uz ht h₃⟩

end FPP3
