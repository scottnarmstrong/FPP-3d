module

public import FPP3.Prism.PathCost
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic.Linarith

/-!
# Countably many paths suffice at fixed endpoints

Restrict each density to a compact ball and adjoin its passage time as
one extra real coordinate. This range is separable without any assumption
about measurability of the passage time. Choose one near-optimal curve at
each of a countable dense family of points.
-/

public section

open MeasureTheory TopologicalSpace IsotropicVariance Set Metric
open scoped ENNReal

namespace FPP3

theorem countable_range_net {Ω X : Type*} [Nonempty Ω]
    [MetricSpace X] [SecondCountableTopology X] (g : Ω → X) :
    ∃ v : ℕ → Ω, ∀ ω : Ω, ∀ δ : ℝ, 0 < δ → ∃ j, dist (g ω) (g (v j)) < δ := by
  let d := denseSeq (Set.range g)
  choose v hv using fun n => (d n).property
  refine ⟨v, fun ω δ hδ => ?_⟩
  obtain ⟨j, hj⟩ := (denseRange_denseSeq (Set.range g)).exists_dist_lt
    (⟨g ω, Set.mem_range_self ω⟩ : Set.range g) hδ
  refine ⟨j, ?_⟩
  rw [hv j]
  exact hj

variable {m : ℕ} {a b ε : ℝ}

theorem near_path_length {ρ : Pt m → ℝ} (hρ : Measurable ρ)
    (ha : 0 < a) (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε)
    {γ : RectifiableCurve (Pt m)} (hγ : NearCurve ρ ε γ) :
    γ.length.toReal ≤ (b * dist (γ.toFun 0) (γ.toFun 1) + ε) / a := by
  have hh := nearCurve_chord hρ ha.le hab hε hγ le_rfl zero_le_one le_rfl
  rw [γ.cumulativeLength_of_one_le le_rfl, γ.cumulativeLength_of_nonpos le_rfl, sub_zero] at hh
  exact (le_div_iff₀' ha).mpr hh

theorem path_point_le_length {E : Type*} [MetricSpace E] (γ : RectifiableCurve E)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : dist (γ.toFun t) (γ.toFun 0) ≤ γ.length.toReal := by
  have hh := dist_le_arc γ le_rfl ht.1 ht.2
  rw [γ.cumulativeLength_of_nonpos le_rfl, sub_zero, dist_comm] at hh
  exact hh.trans ((γ.monotone_cumulativeLength ht.2).trans_eq (γ.cumulativeLength_of_one_le le_rfl))

theorem countable_near_paths {Ω : Type*} [Nonempty Ω] (q : Ω → Pt m → ℝ)
    (hq : ∀ ω, Continuous (q ω)) (ha : 0 < a) (hab : ∀ ω z, a ≤ q ω z ∧ q ω z ≤ b)
    (x y : Pt m) (hε : 0 < ε) :
    ∃ γ : ℕ → RectifiableCurve (Pt m),
      (∀ j, (γ j).toFun 0 = x ∧ (γ j).toFun 1 = y) ∧
      ∀ ω, ∃ j, pathCost (q ω) (γ j) ≤ passageTime (q ω) x y + ε := by
  have hb : 0 < b := by
    obtain ⟨ω⟩ : Nonempty Ω := inferInstance
    exact ha.trans_le ((hab ω x).1.trans (hab ω x).2)
  let K := (b * dist x y + ε / 2) / a
  have hK : 0 < K := by unfold K; positivity
  let B := closedBall x K
  let : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  let qB (ω : Ω) : C(B, ℝ) := ⟨fun z => q ω z.val, (hq ω).comp continuous_subtype_val⟩
  let g := fun ω => (qB ω, passageTime (q ω) x y)
  obtain ⟨v, hv⟩ := countable_range_net g
  choose γ h0 h1 hc using fun j => exists_near_path (fun z => (hab (v j) z).2) x y (half_pos hε)
  have hl (j) : (γ j).length.toReal ≤ K := by
    have hh := near_path_length (hq (v j)).measurable ha (hab (v j)) (half_pos hε).le
      ((pathCost_near_iff (fun z => (hab (v j) z).2) (half_pos hε).le (γ j)
        (h0 j) (h1 j)).mpr (hc j))
    rw [h0 j, h1 j] at hh
    exact hh
  refine ⟨γ, fun j => ⟨h0 j, h1 j⟩, fun ω => ?_⟩
  let δ := ε / 2 / (K + 1)
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨j, hj⟩ := hv ω δ hδ
  rw [Prod.dist_eq, max_lt_iff] at hj
  have hnear (t) (ht : t ∈ Icc (0 : ℝ) 1) :
      q ω ((γ j).toFun t) ≤ q (v j) ((γ j).toFun t) + δ := by
    have ht' : (γ j).toFun t ∈ B := by
      have hh := path_point_le_length (γ j) ht
      rw [h0 j] at hh
      exact hh.trans (hl j)
    have hh := (ContinuousMap.dist_apply_le_dist (f := qB ω) (g := qB (v j))
      ⟨_, ht'⟩).trans hj.1.le
    rw [Real.dist_eq] at hh
    exact sub_le_iff_le_add'.mp (abs_le.mp hh).2
  have htime : passageTime (q (v j)) x y ≤ passageTime (q ω) x y + δ := by
    have hh := hj.2.le
    rw [dist_comm, Real.dist_eq] at hh
    exact sub_le_iff_le_add'.mp (abs_le.mp hh).2
  have hcomp := pathCost_comparison (fun z => (hab (v j) z).2) hδ.le _ hnear
  have hd : δ * (K + 1) = ε / 2 := div_mul_cancel₀ _ (by positivity)
  exact ⟨j, by linarith only [hcomp, hd, hc j, htime, mul_le_mul_of_nonneg_left (hl j) hδ.le]⟩

end FPP3
