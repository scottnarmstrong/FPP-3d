module

public import FPP3.Growth.SpatialClosure
public import FPP3.Braids.BlockLocalization
public import FPP3.Braids.SpatialTransfer
public import FPP3.Braids.TranslateRoute
import Mathlib.Tactic.Linarith

/-!
# Local information in separated balls
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField} {s H : ℝ}

variable {I : Type} {x y p : BraidSpace} {a b : ℚ} {w : RationalTrajectory} {B D : ℝ}
    {v : I → BraidSpace}

theorem spatial_move (hab : a ≤ b) (p : BraidSpace) :
    ActionLe (translateRational 0 p X) w (Icc a b) a b D ↔
      ActionLe X (fun l => w l + p) (Icc a b) a b D := by
  constructor
  · intro h
    simpa only [add_zero,sub_zero] using translated_action hab h
  intro h
  obtain ⟨q,hq,hq'⟩ := (actionLe_interval_iff hab).mp h
  refine actionLe_of_budget ⟨q,hq,?_⟩
  intro l hl m hm hlm
  change translateRational 0 p X _ (w l,w m) ≤ q m - q l
  rw [translate_spatial_eval]
  exact hq' _ hl _ hm hlm

theorem translate_spatial_info (p : BraidSpace) (B : ℝ) :
    @Measurable _ _ (spatialActionInfo (closedBall p B)) (spatialActionInfo (closedBall 0 B))
      (translateRational 0 p) := by
  refine @measurable_generateFrom RationalField RationalField
    (spatialActionInfo (closedBall p B)) (spatialEvents (closedBall 0 B))
    (translateRational 0 p) ?_
  rintro A ⟨a,b,C,H,D,G,hab,hH,hG,hs,rfl⟩
  let f : RationalTrajectory → RationalTrajectory := fun w l => w l + p
  have he : translateRational 0 p ⁻¹' actionHit G (Icc a b) a b D =
      actionHit (f '' G) (Icc a b) a b D := by
    ext X
    constructor
    · rintro ⟨w,hw,h⟩
      exact ⟨_,mem_image_of_mem f hw,(spatial_move hab.le p).mp h⟩
    rintro ⟨_,⟨w,hw,rfl⟩,h⟩
    exact ⟨w,hw,(spatial_move hab.le p).mpr h⟩
  have hf : Continuous f := continuous_pi fun l => (continuous_apply l).add continuous_const
  rw [he]
  refine actionHit_spatial (B := C + ‖p‖) hab hH (hG.image hf) ?_ D
  rintro _ ⟨w,hw,rfl⟩
  refine ⟨?_,?_,?_⟩
  · intro l _
    rw [mem_closedBall,dist_zero_right]
    exact (norm_add_le _ _).trans (add_le_add (pathWindow_norm (hs hw) _) le_rfl)
  · intro l hl
    simpa only [f,mem_closedBall,dist_eq_norm,add_sub_cancel_right,sub_zero] using
      (hs hw).2.1 l hl
  intro l hl m hm h
  simpa only [f,dist_add_right] using pathWindow_modulus (hs hw) hl hm h

theorem spatial_balls_indep (hν : RationalSpatialIndependence ν)
    (hd : Pairwise fun i k => 2*B + 2 < dist (v i) (v k)) :
    iIndep (fun i => spatialActionInfo (closedBall (v i) B)) (ν : Measure RationalField) := by
  classical
  apply (iIndep_iff _ _).mpr
  intro s f
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    intro hf
    let U := ⋃ k ∈ s, closedBall (v k) B
    have hh := hν (closedBall (v i) B) U (1/3) (by norm_num) (by
      intro x hx y hy
      obtain ⟨k,hk⟩ := mem_iUnion.mp hy
      obtain ⟨hk,hy'⟩ := mem_iUnion.mp hk
      have hh := hd (show i ≠ k by rintro rfl; contradiction)
      have ht := dist_triangle (v i) x (v k)
      rw [dist_comm (v i) x] at ht
      linarith only [hh,ht,dist_triangle x y (v k),mem_closedBall.mp hx,mem_closedBall.mp hy'])
    have hm : MeasurableSet[spatialActionInfo U] (⋂ k ∈ s, f k) := by
      refine MeasurableSet.biInter (Finset.countable_toSet s) fun k hk => ?_
      exact spatialActionInfo_mono (subset_iUnion₂_of_subset k hk (Subset.refl _))
        _ (hf k (Finset.mem_insert_of_mem hk))
    rw [Finset.set_biInter_insert,Finset.prod_insert hi,
      ((indep_iff_forall_indepSet _).mp hh _ _ (hf i (Finset.mem_insert_self _ _))
        hm).measure_inter_eq_mul,ih (fun k hk => hf k (Finset.mem_insert_of_mem hk))]

end FPP3
