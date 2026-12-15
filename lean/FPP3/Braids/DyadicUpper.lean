module

public import FPP3.Braids.DyadicBudget
public import FPP3.Braids.KineticTriangle
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The upper estimate on all dyadic intervals
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {w : RationalTrajectory} {g : BudgetPath} {u : ℚ}

def GridRangeBound (w : RationalTrajectory) (a b o : ℚ) (N : ℕ) (R : ℝ) : Prop :=
  ∀ j ≤ 2^N, dyadicTime o N j ∈ Icc a b → ‖w (dyadicTime o N j)‖ ≤ R

theorem dyadicTime_refine (o : ℚ) (hn : n ≤ N) (hj : j ≤ 2^n) :
    ∃ r ≤ 2^N, dyadicTime o N r = dyadicTime o n j := by
  induction N,hn using Nat.le_induction with
  | base => exact ⟨j,hj,rfl⟩
  | succ N _ ih =>
    obtain ⟨r,hr,he⟩ := ih
    exact ⟨2*r,by rw [pow_succ]; omega,(dyadicTime_even o N r).trans he⟩

theorem GridRangeBound.lower (h : GridRangeBound w a b o N R) (hn : n ≤ N) :
    GridRangeBound w a b o n R := by
  intro j hj h'
  obtain ⟨r,hr,he⟩ := dyadicTime_refine o hn hj
  rw [← he] at h' ⊢
  exact h _ hr h'

theorem dyadic_cost_error (hD : DyadicControl X o α C v)
    (hR : GridRangeBound w a b o N ((2:ℝ)^m)) (hn : n ≤ N) (hj : j < 2^n)
    (ha : a ≤ dyadicTime o n j) (hb : dyadicTime o n (j+1) ≤ b) :
    |linkCost X w (dyadicTime o n j) (dyadicTime o n (j+1)) -
      kineticLink w (dyadicTime o n j) (dyadicTime o n (j+1))| ≤ dyadicWeight α C v m n := by
  have he := (dyadicTime_strict o n (Nat.lt_succ_self j))
  have hx := hR.lower hn j hj.le ⟨ha,he.le.trans hb⟩
  have hy := hR.lower hn _ hj ⟨ha.trans he.le,hb⟩
  rw [linkCost_strict _ _ he]
  exact hD m n j hj _ _ hx hy

theorem dyadic_cost_steps (hD : DyadicControl X o α C v)
    (hR : GridRangeBound w a b o N ((2:ℝ)^m)) (hn : n ≤ N) :
    StepBound (fun s t => linkCost X w s t - kineticLink w s t) (dyadicWeight α C v m) a b o n ∧
    StepBound (fun s t => kineticLink w s t - linkCost X w s t) (dyadicWeight α C v m) a b o n := by
  constructor
  · intro j hj ha hb
    exact (le_abs_self _).trans (dyadic_cost_error hD hR hn hj ha hb)
  · intro j hj ha hb
    refine (le_abs_self _).trans ?_
    rw [abs_sub_comm]
    exact dyadic_cost_error hD hR hn hj ha hb

theorem straight_subadditive (hX : RationalComposes X) (x z : BraidSpace) (a b : ℚ) :
    TimeSubadditive (fun s t => linkCost X (linePath x z a) s t - kineticLink (linePath x z a) s t) a b := by
  constructor
  · intro s _ _
    dsimp only
    rw [linkCost_self,kineticLink_self,sub_self]
  intro s t u _ hst htu _
  dsimp only
  have he := linkCost_triangle hX hst htu (linePath x z a)
  rw [linePath_cost,linePath_cost,linePath_cost]
  linarith only [he]

theorem geodesic_subadditive (hg : RationalGeodesic X g a b) :
    TimeSubadditive (fun s t => kineticLink (fun t => (g t).1) s t - linkCost X (fun t => (g t).1) s t) a b := by
  constructor
  · intro s _ _
    dsimp only
    rw [linkCost_self,kineticLink_self,sub_self]
  intro s t u hs hst htu hu
  dsimp only
  rw [geodesic_cost hg hs (hst.trans htu) hu,geodesic_cost hg hs hst (htu.trans hu),
    geodesic_cost hg (hs.trans hst) htu hu]
  linarith only [kineticLink_triangle hst htu (fun t => (g t).1)]

theorem dyadic_geodesic_lower (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hD : DyadicControl X o α C v) (hg : RationalGeodesic X g a b)
    (hR : GridRangeBound (fun t => (g t).1) a b o N ((2:ℝ)^m))
    (hn : n ≤ N) (hj : j ≤ k) (hk : k ≤ 2^N)
    (ha : a ≤ dyadicTime o N j) (hb : dyadicTime o N k ≤ b)
    (hδ : (dyadicTime o N k:ℝ) - (dyadicTime o N j:ℝ) ≤ dyadicSize n) :
    kineticLink (fun t => (g t).1) (dyadicTime o N j) (dyadicTime o N k) -
      linkCost X (fun t => (g t).1) (dyadicTime o N j) (dyadicTime o N k) ≤ dyadicBudget α C v m n :=
  dyadic_interval_bound hα hC hv (geodesic_subadditive hg)
    (fun _ hm => (dyadic_cost_steps hD hR hm.2).2) hn hj hk ha hb hδ

def DyadicInterval (o a b : ℚ) (n N j k : ℕ) : Prop :=
  n ≤ N ∧ j < k ∧ k ≤ 2^N ∧ a = dyadicTime o N j ∧ b = dyadicTime o N k ∧
    (b:ℝ) - (a:ℝ) ≤ dyadicSize n

theorem DyadicInterval.lt (hI : DyadicInterval o a b n N j k) : a < b := by
  obtain ⟨_,hj,_,rfl,rfl,_⟩ := hI
  exact dyadicTime_strict _ _ hj

theorem DyadicInterval.size (hI : DyadicInterval o a b n N j k) :
    (b:ℝ) - (a:ℝ) ≤ dyadicSize n :=
  hI.2.2.2.2.2

theorem dyadic_line_upper (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hD : DyadicControl X o α C v) (hX : RationalComposes X)
    (hI : DyadicInterval o a b n N j k) (hz : ∀ t ∈ Icc a b, ‖linePath x z a t‖ ≤ (2:ℝ)^m) :
    linkCost X (linePath x z a) a b - kineticLink (linePath x z a) a b ≤
      dyadicBudget α C v m n := by
  have hr : GridRangeBound (linePath x z a) a b o N ((2:ℝ)^m) :=
    fun _ _ ht => hz _ ht
  obtain ⟨hn,hj,hk,rfl,rfl,hδ⟩ := hI
  exact dyadic_interval_bound hα hC hv (straight_subadditive hX _ _ _ _)
    (fun _ hm => (dyadic_cost_steps hD hr hm.2).1) hn hj.le hk le_rfl le_rfl hδ

theorem dyadic_upper (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hD : DyadicControl X o α C v) (hX : RationalComposes X)
    (hI : DyadicInterval o a b n N j k) (hx : ‖x‖ ≤ (2:ℝ)^m) (hy : ‖y‖ ≤ (2:ℝ)^m) :
    X (rationalStep a b hI.lt) (x,y) - kinetic ((b:ℝ)-(a:ℝ)) x y ≤
      dyadicBudget α C v m n := by
  obtain ⟨z,he,hz⟩ := bounded_chord hI.lt hx hy
  have hh := dyadic_line_upper hα hC hv hD hX hI hz
  rw [linkCost_strict _ _ hI.lt,kineticLink,linePath_left,he] at hh
  exact hh

end FPP3
