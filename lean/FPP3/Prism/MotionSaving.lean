module

public import FPP3.Prism.MotionBridge
import Mathlib.Tactic.Linarith

/-!
# Saving a definite amount by cutting out the middle of a path
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2}
  {a b W c δ η p t G l r : ℝ} {x y : Pt 2}

theorem cut_cost_lower {ρ : Pt 2 → ℝ} (hm : Measurable ρ)
    (ha : 0 ≤ a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (γ : RectifiableCurve (Pt 2))
    (hl : l ∈ Icc (0 : ℝ) 1) (hr : r ∈ Icc (0 : ℝ) 1) (hlr : l ≤ r) :
    pathCost ρ (γ.subcurve 0 l le_rfl hl.1 hl.2) +
      a * (γ.cumulativeLength r - γ.cumulativeLength l) +
      pathCost ρ (γ.subcurve r 1 hr.1 hr.2 le_rfl) ≤ pathCost ρ γ := by
  have hh := pathCost_lower ha hb (γ.subcurve l r hl.1 hlr hr.2)
  rw [γ.length_subcurve, γ.arcLengthMeasure_Icc,
    ENNReal.toReal_ofReal (sub_nonneg.mpr (γ.monotone_cumulativeLength hlr))] at hh
  have hsum : pathCost ρ (γ.subcurve 0 l le_rfl hl.1 hl.2) +
      pathCost ρ (γ.subcurve l r hl.1 hlr hr.2) =
      pathCost ρ (γ.subcurve 0 r le_rfl hr.1 hr.2) := by
    unfold pathCost
    have hu : ∀ z, ρ z ≤ b := fun z => (hb z).2
    rw [← ENNReal.toReal_add (pathCost_finite hu _) (pathCost_finite hu _),
      γ.cost_subcurve_add hm.ennreal_ofReal le_rfl hl.1 hlr hr.2]
  exact (add_le_add (add_le_add le_rfl hh) le_rfl).trans_eq
    ((congrArg (· + pathCost ρ (γ.subcurve r 1 hr.1 hr.2 le_rfl)) hsum).trans
      (pathCost_split hm (fun z => (hb z).2) γ hr))

theorem motion_saving (h0 : g (γ.toFun 0) = x) (h1 : h (γ.toFun 1) = y)
    (hal : Aligned γ W c δ) (hp : p ∈ Icc (0 : ℝ) 1) (ht : Pt.lon (γ.toFun p) = t)
    (hg : TransverseMotion g η) (hh : TransverseMotion h η) (hη : 0 ≤ η)
    (hl : t - 2 ∈ Icc (Pt.lon (g (γ.toFun 0))) (Pt.lon (g (γ.toFun 1))))
    (hr : t + 2 ∈ Icc (Pt.lon (h (γ.toFun 0))) (Pt.lon (h (γ.toFun 1))))
    (hshiftL : t + G ≤ Pt.lon (g (γ.toFun p))) (hshiftR : Pt.lon (h (γ.toFun p)) ≤ t - G)
    (htr : dist (Pt.tr (g (γ.toFun p))) (Pt.tr (h (γ.toFun p))) ≤ η * G)
    (hW : W ≤ G) (hc : 0 < c) (hG : 0 ≤ G) (hgap : 2 ≤ c * G)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hbig : 16 * b ≤ a * G) (hs : b * (δ + 2 * η) ≤ a / 4) :
    ∃ U V : RectifiableCurve (Pt 2), MotionPiece 1 t g U ∧ MotionPiece (-1) t h V ∧
      g (U.toFun 0) = x ∧ h (V.toFun 1) = y ∧
      ∀ ρ : Pt 2 → ℝ, Measurable ρ → (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
        pathCost ρ U + motionBridge b g h U V + pathCost ρ V + a * G ≤ pathCost ρ γ := by
  obtain ⟨l, hl', hlp, hdL, hL, hu⟩ := motion_left_cut hal hp ht hW hc hG hgap hl hshiftL
  obtain ⟨r, hr', hpr, hdR, hR, hv⟩ := motion_right_cut hal hp ht hW hc hG hgap hr hshiftR
  have hh' := bridge_length hal hg hh hη hl'.1 hlp hpr hr'.2 hdL hdR hW hL hR htr
  have hcost := bridge_cost hb ha hG hbig hs (by linarith only [hL, hR]) hh'
  refine ⟨_, _, hu, hv, ?_, ?_, ?_⟩
  · rw [γ.subcurve_start, h0]
  · rw [γ.subcurve_end, h1]
  intro ρ hm hab
  rw [motionBridge, γ.subcurve_end, γ.subcurve_start]
  linarith only [hcost, cut_cost_lower hm ha hab γ hl' hr' (hlp.trans hpr)]

end FPP3
