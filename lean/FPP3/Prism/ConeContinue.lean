module

public import FPP3.Prism.ConeVisit
import Mathlib.Tactic.Linarith

/-!
# Continuing a competitor along the actual path between two visits
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {d e W c α ε b u : ℝ} {x y : Pt 2}

theorem visit_continuation (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (hd : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)))
    (he : e ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1))) (hgap : W ≤ e - d)
    (hx : Pt.lon x = d) (hy : Pt.lon y = e) (hu : u ≤ 1)
    (hleft : dist (crossingPoint Pt.lon γ d) x ≤ 2 * u)
    (hright : dist (crossingPoint Pt.lon γ e) y ≤ 2 * u) :
    ∃ V : RectifiableCurve (Pt 2), V.toFun 0 = x ∧ V.toFun 1 = y ∧
      V.length.toReal ≤ coneSlope c * (e - d) ∧ ConeArc e W (coneSlope c) V 0 ∧
      ∀ ρ : Pt 2 → ℝ, Measurable ρ → (∀ z, ρ z ≤ b) → 0 ≤ b →
        pathCost ρ V ≤ pathCost ρ
          (γ.subcurve (firstDepth Pt.lon γ d) (firstDepth Pt.lon γ e)
            (depth_visits Pt.continuous_lon hd).1.1
            (firstDepth_mono Pt.continuous_lon hd he (by linarith))
            (depth_visits Pt.continuous_lon he).1.2) + 4 * b * u := by
  let l := firstDepth Pt.lon γ d
  let r := firstDepth Pt.lon γ e
  let X := crossingPoint Pt.lon γ d
  let Y := crossingPoint Pt.lon γ e
  have hl : l ∈ Icc (0 : ℝ) 1 := (depth_visits Pt.continuous_lon hd).1
  have hr : r ∈ Icc (0 : ℝ) 1 := (depth_visits Pt.continuous_lon he).1
  have hX : Pt.lon X = d := (depth_visits Pt.continuous_lon hd).2.2.1
  have hY : Pt.lon Y = e := (depth_visits Pt.continuous_lon he).2.2.1
  have hlr : l ≤ r := firstDepth_mono Pt.continuous_lon hd he (by linarith)
  have hlo : dist x X ≤ 2 * u := by rw [dist_comm]; exact hleft
  have hhi : dist Y y ≤ 2 * u := hright
  let M := γ.subcurve l r hl.1 hlr hr.2
  have hM : M.length.toReal + 4 ≤ coneSlope c * (e - d) := by
    unfold M
    rw [length_subarc]
    refine continuation_length_budget hc hW hgap ?_
    intro hlen
    exact (hal l r hl.1 hlr hr.2 hlen).1.trans_eq (congrArg₂ (· - ·) hY hX)
  have he' : M.toFun 1 = (chord Y y).toFun 0 :=
    (γ.subcurve_end hl.1 hlr hr.2).trans (chord_start Y y).symm
  let Z := M.concat (chord Y y) he'
  have hZ : ConeArc e W (coneSlope c) Z 0 := by
    refine coneArc_concat he' (first_visit_arc hal hc hW he hl.1 hlr ?_)
      (rounded_visit_chord hY hy hc hW (by linarith))
    rw [chord_length, add_zero]
    linarith
  have he'' : (chord x X).toFun 1 = Z.toFun 0 :=
    (chord_end x X).trans ((M.concat_start _ _).trans (γ.subcurve_start hl.1 hlr hr.2)).symm
  have hlen : dist x X + Z.length.toReal ≤ coneSlope c * (e - d) := by
    unfold Z
    rw [concat_length, chord_length]
    linarith only [hM, hlo, hhi, hu]
  have hL : ConeArc e W (coneSlope c) (chord x X) (Z.length.toReal + 0) := by
    have hh := coneSlope_lower hc
    have hv := mul_nonneg (show 0 ≤ coneSlope c by linarith) (show 0 ≤ W by linarith)
    refine coneArc_chord ?_ ?_
    · rw [coneAllowance, hx]
      exact ⟨by linarith, by linarith only [hlen, hv]⟩
    rw [coneAllowance, hX]
    exact ⟨by linarith, by linarith only [hlen, hv, dist_nonneg (x := x) (y := X)]⟩
  refine ⟨(chord x X).concat Z he'', ?_, ?_, ?_, coneArc_concat he'' hL hZ, ?_⟩
  · rw [RectifiableCurve.concat_start, chord_start]
  · unfold Z
    rw [RectifiableCurve.concat_end, RectifiableCurve.concat_end, chord_end]
  · rw [concat_length, chord_length]
    exact hlen
  intro ρ hm hb hb'
  unfold Z
  rw [concat_cost hm hb, concat_cost hm hb]
  have h₁ := (chord_cost hb hb' x X).trans (mul_le_mul_of_nonneg_left hlo hb')
  have h₂ := (chord_cost hb hb' Y y).trans (mul_le_mul_of_nonneg_left hhi hb')
  unfold M
  linarith only [h₁, h₂]

end FPP3
