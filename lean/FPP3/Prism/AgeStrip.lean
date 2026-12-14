module

public import FPP3.Prism.PrefixPath
public import FPP3.Prism.GoodOccupation
import Mathlib.Tactic.Linarith

/-!
# Coordinate ages and the interior of a strip

A first visit to depth t − 3r/2 gives an arc of length r/16
inside the strip even without alignment. The neighboring cells
stay in the strip with its upper endpoint excluded.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι]

noncomputable def ageStrip (C : ι → Pt 2) (t a b : ℝ) : Finset ι :=
  Finset.univ.filter fun i => a ≤ t - Pt.lon (C i) ∧ t - Pt.lon (C i) < b

theorem mem_ageStrip {C : ι → Pt 2} {t a b : ℝ} {i : ι} :
    i ∈ ageStrip C t a b ↔ a ≤ t - Pt.lon (C i) ∧ t - Pt.lon (C i) < b := by
  simp [ageStrip]

theorem middle_arc {γ : RectifiableCurve (Pt 2)} {r t : ℝ} (hr : 16 < r) (ht : 2 * r ≤ t)
    (h0 : γ.toFun 0 = 0) (h1 : Pt.lon (γ.toFun 1) = t) :
    r ≤ γ.length.toReal ∧ ∃ u v, 0 ≤ u ∧ u ≤ v ∧ v ≤ 1 ∧
      γ.cumulativeLength v - γ.cumulativeLength u = r / 16 ∧
      ∀ p ∈ Icc u v, ∀ z, dist (γ.toFun p) z ≤ 2 →
        5 * r / 4 ≤ t - Pt.lon z ∧ t - Pt.lon z < 7 * r / 4 := by
  have he : r ≤ γ.length.toReal := by
    have hh := dist_le_arc γ le_rfl zero_le_one le_rfl
    have hd := (abs_le.mp (lon_abs_le_dist (γ.toFun 0) (γ.toFun 1))).1
    rw [h0, Pt.lon_zero, h1] at hd
    rw [h0, γ.cumulativeLength_of_one_le le_rfl, γ.cumulativeLength_of_nonpos le_rfl] at hh
    linarith
  have hv : t - 3 * r / 2 ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by
    rw [h0, Pt.lon_zero, h1]
    constructor <;> linarith
  let x := crossingPoint Pt.lon γ (t - 3*r/2)
  have hx : Pt.lon x = t - 3 * r / 2 := (depth_visits Pt.continuous_lon hv).2.2.1
  obtain ⟨u,v,hu,huv,hv',hlen,hball⟩ := arc_in_ball (δ := γ) (x := x)
    (show 0 ≤ r / 16 by linarith) (by linarith) (depth_visits Pt.continuous_lon hv).1
    (mem_closedBall_self (by linarith))
  refine ⟨he,u,v,hu,huv,hv',hlen, fun p hp z hz => ?_⟩
  have hh := (lon_abs_le_dist x z).trans (dist_triangle x (γ.toFun p) z)
  rw [dist_comm x (γ.toFun p), hx] at hh
  constructor <;> linarith only [hr, (abs_le.mp hh).1, (abs_le.mp hh).2,
    mem_closedBall.mp (hball p hp), hz]

end FPP3
