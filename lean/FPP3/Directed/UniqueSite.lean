module

public import FPP3.Directed.SeparatedSites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A stationary continuous potential in a quadratic well has at most one minimizing site
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

open scoped ENNReal RealInnerProductSpace

variable {F : SitePotential} {P : Measure SitePotential} {D : BraidSpace → ℝ}
    {e w : BraidSpace} {r p L : ℝ}

theorem StationaryPotential.straddles_null [IsFiniteMeasure P] (hP : StationaryPotential P)
    (hc : Continuous D) (h : QuadraticPenalty D L) (hL : 0 < L)
    (hab : a < b) (R : ℝ) (e : BraidSpace) : P (straddles D e R a b) = 0 := by
  obtain ⟨r,hr,hgap⟩ := short_shifts hab e
  let A (i) := movePotential (r i • e) ⁻¹' straddles D e R a b
  have hm := (straddles_closed hc e R a b).measurableSet
  have ha (i) : MeasurableSet (A i) := (hP _).measurable hm
  have he (i) : P (A i) = P (straddles D e R a b) :=
    (hP _).measure_preimage hm.nullMeasurableSet
  have hd : Pairwise (Function.onFun Disjoint A) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with ho|ho
    · exact straddles_disjoint h hL (hr ho) (hgap i j) R
    exact (straddles_disjoint h hL (hr ho) (hgap j i) R).symm
  by_contra hn
  have heq := measure_iUnion (μ := P) hd ha
  simp only [he,ENNReal.tsum_const_eq_top_of_ne_zero hn] at heq
  exact measure_ne_top P _ heq

theorem StationaryPotential.ordered_ae [IsFiniteMeasure P] (hP : StationaryPotential P)
    (hc : Continuous D) (h : QuadraticPenalty D L) (hL : 0 < L) (e : BraidSpace) :
    ∀ᵐ F ∂P, ∀ x y, SiteMinimum F D x → SiteMinimum F D y → ⟪y,e⟫ ≤ ⟪x,e⟫ := by
  have hh (i : ℕ) (l m : ℚ) (hl : (l:ℝ) < m) :
      ∀ᵐ F ∂P, F ∉ straddles D e i l m := by
    exact ae_iff.mpr (by simpa only [not_not,Set.ofPred_mem_eq]
      using hP.straddles_null hc h hL hl i e)
  filter_upwards [ae_all_iff.mpr (fun i => ae_all_iff.mpr fun l =>
    ae_all_iff.mpr fun m => ae_all_iff.mpr (hh i l m))] with F hF
  intro x y hx hy
  by_contra! hlt
  obtain ⟨l,h₁,h₂⟩ := exists_rat_btwn hlt
  obtain ⟨m,h₃,h₄⟩ := exists_rat_btwn h₂
  obtain ⟨i,hi⟩ := exists_nat_ge (max ‖x‖ ‖y‖)
  exact hF i l m h₃ ⟨⟨x,(le_max_left _ _).trans hi,hx,h₁.le⟩,
    ⟨y,(le_max_right _ _).trans hi,hy,h₄.le⟩⟩

theorem StationaryPotential.unique [IsFiniteMeasure P] (hP : StationaryPotential P)
    (hc : Continuous D) (h : QuadraticPenalty D L) (hL : 0 < L) :
    ∀ᵐ F ∂P, ∀ x y, SiteMinimum F D x → SiteMinimum F D y → x = y := by
  filter_upwards [ae_all_iff.mpr (fun n =>
    hP.ordered_ae hc h hL (denseSeq BraidSpace n))] with F hF
  intro x y hx hy
  have hh (v : BraidSpace) : ⟪x-y,v⟫ ≤ 0 := by
    refine (denseRange_denseSeq BraidSpace).induction_on v
      (isClosed_le (continuous_const.inner continuous_id) continuous_const) fun i => ?_
    rw [inner_sub_left]
    exact sub_nonpos.mpr (hF i y x hy hx)
  have he := hh (x-y)
  rw [real_inner_self_eq_norm_sq] at he
  exact sub_eq_zero.mp (norm_eq_zero.mp (by nlinarith only [he]))

end FPP3
