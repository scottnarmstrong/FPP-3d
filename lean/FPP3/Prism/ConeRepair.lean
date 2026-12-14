module

public import FPP3.Prism.ConePrice
public import FPP3.Prism.MotionSaving
import Mathlib.Tactic.Linarith

/-!
# Chord estimates inside the restricted path class

Removing a middle arc and replacing it by its chord cannot exhaust the
length allowance on an earlier part of the path. On the chord itself
we interpolate the original allowances.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {W L a b ε l r : ℝ} {y : Pt 2} {ρ : Pt 2 → ℝ}

theorem coneArc_shortcut (hγ : ConePath W L y γ) (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1) :
    ConeArc (Pt.lon y) W L (chord (γ.toFun l) (γ.toFun r)) (remainingLength γ r) := by
  refine coneArc_chord (coneAllowance_mono (hγ.2.2 _ ⟨hl, hlr.trans hr⟩) ?_)
    (coneAllowance_mono (hγ.2.2 _ ⟨hl.trans hlr, hr⟩) (by linarith))
  unfold remainingLength
  linarith only [dist_le_arc γ hl hlr hr]

theorem conePrice_repair (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b)
    (hγ : ConePath W L y γ)
    (hl : l ∈ Icc (0 : ℝ) 1) (hr : r ∈ Icc (0 : ℝ) 1) (hlr : l ≤ r) :
    conePrice W L ρ y ≤ pathCost ρ (γ.subcurve 0 l le_rfl hl.1 hl.2) +
      (b * dist (γ.toFun l) (γ.toFun r) + pathCost ρ (γ.subcurve r 1 hr.1 hr.2 le_rfl)) := by
  let U := γ.subcurve 0 l le_rfl hl.1 hl.2
  let V := γ.subcurve r 1 hr.1 hr.2 le_rfl
  let M := chord (γ.toFun l) (γ.toFun r)
  have he : M.toFun 1 = V.toFun 0 :=
    (chord_end _ _).trans (γ.subcurve_start hr.1 hr.2 le_rfl).symm
  let Z := M.concat V he
  have he' : U.toFun 1 = Z.toFun 0 :=
    (γ.subcurve_end le_rfl hl.1 hl.2).trans
      ((M.concat_start V he).trans (chord_start _ _)).symm
  have hV : ConeArc (Pt.lon y) W L V 0 :=
    coneArc_subarc hγ.2.2 hr.1 hr.2 le_rfl (by rw [remaining_one, add_zero])
  have hlen : V.length.toReal = remainingLength γ r := by
    unfold V
    rw [length_subarc, γ.cumulativeLength_of_one_le le_rfl, remainingLength]
  have hZ : ConeArc (Pt.lon y) W L Z 0 := by
    refine coneArc_concat he ?_ hV
    rw [hlen, add_zero]
    exact coneArc_shortcut hγ hl.1 hlr hr.2
  have hU : ConeArc (Pt.lon y) W L U (Z.length.toReal + 0) := by
    refine coneArc_subarc hγ.2.2 le_rfl hl.1 hl.2 ?_
    unfold Z M
    rw [concat_length, chord_length, hlen]
    unfold remainingLength
    linarith only [dist_le_arc γ hl.1 hlr hr.2]
  have h : ConePath W L y (U.concat Z he') :=
    ⟨(U.concat_start _ _).trans ((γ.subcurve_start le_rfl hl.1 hl.2).trans hγ.1),
      (U.concat_end _ _).trans ((M.concat_end _ _).trans
        ((γ.subcurve_end hr.1 hr.2 le_rfl).trans hγ.2.1)), coneArc_concat he' hU hZ⟩
  refine (conePrice_le ρ h).trans ?_
  unfold Z
  rw [concat_cost hm hb, concat_cost hm hb]
  exact add_le_add le_rfl (add_le_add (chord_cost hb hb' _ _) le_rfl)

theorem cone_near_chord (hm : Measurable ρ) (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hγ : ConePath W L y γ) (hnear : pathCost ρ γ ≤ conePrice W L ρ y + ε)
    (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1) :
    a * (γ.cumulativeLength r - γ.cumulativeLength l) ≤ b * dist (γ.toFun l) (γ.toFun r) + ε := by
  have hL : l ∈ Icc (0 : ℝ) 1 := ⟨hl, hlr.trans hr⟩
  have hR : r ∈ Icc (0 : ℝ) 1 := ⟨hl.trans hlr, hr⟩
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hh := conePrice_repair hm (fun z => (hb z).2) hb' hγ hL hR hlr
  linarith only [hh, hnear, cut_cost_lower hm ha.le hb γ hL hR hlr]

end FPP3
