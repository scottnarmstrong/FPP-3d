module

public import FPP3.Prism.ConeVisit
public import FPP3.Prism.PriceCuts
import Mathlib.Tactic.Linarith

/-!
# Comparing the restricted price with the price at the first visit
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {d W c α ε b u z : ℝ} {y : Pt 2} {ρ : Pt 2 → ℝ}

theorem first_visit_prefix (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (h0 : γ.toFun 0 = 0) (hd : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)))
    (hy : Pt.lon y = d) (hnear : dist (crossingPoint Pt.lon γ d) y ≤ 2) :
    ∃ U : RectifiableCurve (Pt 2), ConePath W (coneSlope c) y U ∧
      ∀ ρ : Pt 2 → ℝ, Measurable ρ → (∀ z, ρ z ≤ b) → 0 ≤ b →
        pathCost ρ U ≤ pathCost ρ
          (γ.subcurve 0 (firstDepth Pt.lon γ d) le_rfl (depth_visits Pt.continuous_lon hd).1.1
            (depth_visits Pt.continuous_lon hd).1.2) + b * dist (crossingPoint Pt.lon γ d) y := by
  let p := firstDepth Pt.lon γ d
  let x := crossingPoint Pt.lon γ d
  have hp : p ∈ Icc (0 : ℝ) 1 := (depth_visits Pt.continuous_lon hd).1
  have hx : Pt.lon x = d := (depth_visits Pt.continuous_lon hd).2.2.1
  let V := γ.subcurve 0 p le_rfl hp.1 hp.2
  have he : V.toFun 1 = (chord x y).toFun 0 :=
    (γ.subcurve_end le_rfl hp.1 hp.2).trans (chord_start x y).symm
  refine ⟨V.concat (chord x y) he,
    ⟨(V.concat_start _ _).trans ((γ.subcurve_start le_rfl hp.1 hp.2).trans h0),
      (V.concat_end _ _).trans (chord_end x y), ?_⟩, ?_⟩
  · rw [hy]
    refine coneArc_concat he (first_visit_arc hal hc hW hd le_rfl hp.1 ?_)
      (rounded_visit_chord hx hy hc hW hnear)
    rw [chord_length, add_zero]
    exact hnear
  intro ρ hm hb hb'
  rw [concat_cost hm hb]
  exact add_le_add le_rfl (chord_cost hb hb' x y)

theorem cone_arrival_estimate (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (h0 : γ.toFun 0 = 0) (hd : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)))
    (hy : Pt.lon y = d) (hu : u ≤ 1) (hnear : dist (crossingPoint Pt.lon γ d) y ≤ 2 * u)
    (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b)
    (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ) (hz : |arrival ρ γ d - z| ≤ u) :
    (∃ U, ConePath W (coneSlope c) y U) ∧
    |conePrice W (coneSlope c) ρ y - z| ≤ ε + (2 * b + 1) * u := by
  obtain ⟨U, hU, hcost⟩ := first_visit_prefix (b := b) hal hc hW h0 hd hy (by linarith)
  have he := (conePrice_le ρ hU).trans (hcost ρ hm hb hb')
  have hp := subarc_cost_bound hm hb hε hγ le_rfl
    (depth_visits Pt.continuous_lon hd).1.1 (depth_visits Pt.continuous_lon hd).1.2
  rw [h0] at hp
  have hh : arrival ρ γ d ≤ conePrice W (coneSlope c) ρ y +
      b * dist (crossingPoint Pt.lon γ d) y := by
    refine (Profiles.passageTime_triangle hm hb 0 y _).trans
      (add_le_add (passageTime_le_conePrice hb ⟨U, hU⟩) ?_)
    rw [dist_comm]
    exact Profiles.passageTime_le_mul_dist hb hb' _ _
  have hx := mul_le_mul_of_nonneg_left hnear hb'
  unfold arrival crossingPoint at hz hh
  unfold crossingPoint at hx he
  refine ⟨⟨U, hU⟩, abs_le.mpr ?_⟩
  constructor <;> linarith only [he, hp, hh, hx, hε, (abs_le.mp hz).1, (abs_le.mp hz).2]

end FPP3
