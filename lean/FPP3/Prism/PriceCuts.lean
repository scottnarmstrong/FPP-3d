module

public import FPP3.Prism.SplitCost
public import FPP3.Prism.HalfSpace
import Mathlib.Tactic.Linarith

/-!
# Deterministic cuts for the arrival-price argument

Stop the initial piece at the first visit two units before the target.
Start the terminal piece at the last visit two units beyond it.
On the alignment event both endpoints are close to the crossing label.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

/-- Arrival time at the first crossing of a specified plane. -/
noncomputable def arrival (ρ : Pt 2 → ℝ) (γ : RectifiableCurve (Pt 2)) (t : ℝ) : ℝ :=
  passageTime ρ 0 (crossingPoint Pt.lon γ t)

/-- Every point of the path has one unit of clearance from the complement of S. -/
def WithinNoise (S : Set (Pt 2)) (γ : RectifiableCurve (Pt 2)) : Prop :=
  ∀ t ∈ Icc (0 : ℝ) 1, closedBall (γ.toFun t) 1 ⊆ S

theorem price_cuts {γ : RectifiableCurve (Pt 2)} {y : Pt 2} {t : ℝ}
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y) (ht : 2 ≤ t) (ht' : t + 2 ≤ Pt.lon y) :
    ∃ L R : RectifiableCurve (Pt 2),
      L.toFun 0 = 0 ∧ R.toFun 1 = y ∧
      WithinNoise (planePast 1 t) L ∧ WithinNoise (planePast (-1) (-t)) R ∧
      ∀ {ρ : Pt 2 → ℝ} {b W c α ε : ℝ}, Measurable ρ → (∀ z, ρ z ≤ b) → 0 ≤ b →
        0 < c → 0 ≤ ε → NearCurve ρ ε γ → Aligned γ W c α →
        let D := max W (2 / c)
        dist (L.toFun 1) (crossingPoint Pt.lon γ t) ≤ D ∧
        dist (R.toFun 0) (crossingPoint Pt.lon γ t) ≤ D ∧
        pathCost ρ L ≤ arrival ρ γ t + b * D + ε ∧
        pathCost ρ R ≤ passageTime ρ 0 y - arrival ρ γ t + b * D + 2 * ε := by
  have hh : Pt.lon (γ.toFun 0) = 0 := by rw [h0]; rfl
  have hl : t - 2 ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by
    rw [hh, h1]
    constructor <;> linarith
  have hr : t + 2 ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by
    rw [hh, h1]
    constructor <;> linarith
  have hm : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by
    rw [hh, h1]
    constructor <;> linarith
  have hL := depth_visits Pt.continuous_lon hl
  have hR := depth_visits Pt.continuous_lon hr
  have hM := depth_visits Pt.continuous_lon hm
  let l := firstDepth Pt.lon γ (t - 2)
  let r := lastDepth Pt.lon γ (t + 2)
  let L := γ.subcurve 0 l le_rfl hL.1.1 hL.1.2
  let R := γ.subcurve r 1 hR.2.1.1 hR.2.1.2 le_rfl
  refine ⟨L, R, (γ.subcurve_start le_rfl hL.1.1 hL.1.2).trans h0,
    (γ.subcurve_end hR.2.1.1 hR.2.1.2 le_rfl).trans h1, ?_, ?_, ?_⟩
  · intro p hp
    exact clearance_left (depth_le_before_first (γ := γ) Pt.continuous_lon hl
      (subParam_mapsTo hL.1.1 hp))
  · intro p hp
    exact clearance_right (depth_ge_after_last (γ := γ) Pt.continuous_lon hr
      (subParam_mapsTo hR.2.1.2 hp))
  intro ρ b W c α ε hρ hb hb' hc hε hγ hal D
  have hleft : dist (γ.toFun l) (crossingPoint Pt.lon γ t) ≤ D := by
    have hh := aligned_crossing_dist hal hc hl hm
    rw [sub_sub_cancel, abs_of_pos two_pos] at hh
    exact hh
  have hright : dist (γ.toFun r) (crossingPoint Pt.lon γ t) ≤ D := by
    have hh := aligned_dist hal hc hR.2.1 hM.1
    have he := hM.2.2.1
    unfold crossingPoint at he
    rw [hR.2.2.2.1, he, ← abs_sub_comm, add_sub_cancel_left, abs_of_pos two_pos] at hh
    exact hh
  have heL : L.toFun 1 = γ.toFun l := γ.subcurve_end le_rfl hL.1.1 hL.1.2
  have heR : R.toFun 0 = γ.toFun r := γ.subcurve_start hR.2.1.1 hR.2.1.2 le_rfl
  rw [heL, heR]
  refine ⟨hleft, hright, ?_, ?_⟩
  · rw [dist_comm] at hleft
    exact (prefix_cost_bound hρ hb hb' hε h0 hγ hL.1 (crossingPoint Pt.lon γ t)).trans
      (add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left hleft hb')) le_rfl)
  exact (suffix_cost_bound hρ hb hb' hε h0 h1 hγ hR.2.1 hM.1).trans
    (add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left hright hb')) le_rfl)

end FPP3
