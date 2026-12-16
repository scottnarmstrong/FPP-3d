module

public import FPP3.Growth.SpatialTranslation

/-!
# A point observation is eventually determined inside a large ball
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField} {K ε : ℝ}

variable {I : Type} {x y p : BraidSpace} {a b : ℚ} {w : RationalTrajectory} {B : ℝ} {α : ℕ → ℝ}

theorem site_version (B : ℝ) (z : RationalSite) :
    ∃ g : RationalField → ℝ, Measurable[spatialActionInfo (closedBall 0 B)] g ∧
      ∀ X, RegularField X →
        X ∈ confinedCrossing (closedBall 0 B) z.1.val.1 z.1.val.2 z.2.1 z.2.2
          (rationalObservation X z) → g X = rationalObservation X z := by
  obtain ⟨⟨⟨a,b⟩,hab⟩,x,y⟩ := z
  change a < b at hab
  let i := rationalStep a b hab
  let E := closedBall (0:BraidSpace) B
  let S := {X : RationalField | RegularField X ∧ X ∈ confinedCrossing E a b x y (X i (x,y))}
  let f : S → ℝ := fun X => X.val i (x,y)
  let M := spatialActionInfo E
  have hm : Measurable[M.comap (Subtype.val : S → RationalField)] f := by
    refine measurable_of_Iic fun c => ⟨_,confinedCrossing_spatial isClosed_closedBall hab x y c,?_⟩
    ext X
    change X.val ∈ confinedCrossing E a b x y c ↔ X.val i (x,y) ≤ c
    rw [confinedCrossing_iff X.property.1.2.1 hab.le]
    constructor
    · rintro ⟨w,hx,hy,_,hw⟩
      exact (rational_action_min X.property.1.1 hab x y c).mpr ⟨w,hx,hy,hw⟩
    intro hc
    obtain ⟨w,hx,hy,hs,hw⟩ := confinedCrossing_witness X.property.2
    exact ⟨w,hx,hy,hs,fun L hL => (hw L hL).trans hc⟩
  obtain ⟨g,hg,he⟩ := hm.exists_eq_measurable_comp
  exact ⟨g,hg,fun X hX he' => (congrFun he ⟨X,hX,he'⟩).symm⟩

theorem site_approximation (hα : Tendsto α atTop atTop) :
    ∃ F : ℕ → RationalField → RationalSite → ℝ,
      (∀ j, Measurable[spatialActionInfo (closedBall 0 (α j))] (F j)) ∧
      ∀ z X, RegularField X → ∀ᶠ j in atTop, F j X z = rationalObservation X z := by
  choose g hg he using site_version
  refine ⟨fun j X z => g (α j) z X,?_,?_⟩
  · intro j
    let := spatialActionInfo (closedBall 0 (α j))
    exact .of_eval (hg _)
  rintro ⟨⟨⟨a,b⟩,hab⟩,x,y⟩ X hX
  change a < b at hab
  obtain ⟨K,hK,hl⟩ := hX.2.1 a b
  let T := (b:ℝ)-a
  have ht : 0 ≤ T := sub_nonneg.mpr (by exact_mod_cast hab.le)
  let c := X (rationalStep a b hab) (x,y)
  filter_upwards [hα.eventually (eventually_ge_atTop (confinementRadius T K ‖x‖ c))] with j hj
  refine he _ _ _ hX ?_
  exact confinement_crossing hX.2.1 hX.1 hab hl hK ht le_rfl (le_refl ‖x‖)
    (closedBall_subset_closedBall hj) le_rfl

theorem site_error_shift {F : ℕ → RationalField → RationalSite → ℝ}
    (hr : ∀ᵐ X ∂(ν : Measure RationalField), RegularField X)
    (hs : RationalStationary ν) (hm : ∀ n, Measurable (F n))
    (he : ∀ z X, RegularField X → ∀ᶠ j in atTop, F j X z = rationalObservation X z)
    (p : ℕ → BraidSpace) (z : RationalSite) :
    TendstoInMeasure (ν : Measure RationalField)
      (fun j X => F j (translateRational 0 (p j) X) z -
        rationalObservation (translateRational 0 (p j) X) z)
      atTop (fun _ => 0) := by
  let d := fun j X => F j X z - rationalObservation X z
  have hd (j) : Measurable (d j) :=
    ((measurable_pi_apply z).comp (hm j)).sub (rationalObservation_continuous z).measurable
  have ht : TendstoInMeasure (ν : Measure RationalField) d atTop (fun _ => 0) := by
    refine tendstoInMeasure_of_tendsto_ae (fun n => (hd n).aestronglyMeasurable) ?_
    filter_upwards [hr] with X hX
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [he z X hX] with n hn
    exact (sub_eq_zero.mpr hn).symm
  intro ε hε
  refine (ht ε hε).congr fun j => ?_
  have h := (measurableSet_le (measurable_const (a := ε))
    ((hd j).edist (measurable_const (a := (0:ℝ)))))
  exact ((hs 0 (p j)).measure_preimage h.nullMeasurableSet).symm

end FPP3
