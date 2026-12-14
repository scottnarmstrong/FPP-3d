module

public import FPP3.Prism.ConeChange
public import FPP3.Prism.Decoded
import Mathlib.Tactic.Linarith

/-!
# Attaching the old suffix after a fresh arrival

A low restricted price in the modified medium forces a saving in the
ordinary passage time. Only the initial portion of the old suffix can
be affected by changes behind the cut.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {t W c α ε a b u z δ v : ℝ} {x y : Pt 2}
  {ρ ρ' : Pt 2 → ℝ} {M N : ℕ}

theorem suffix_arrival_bound (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hε : 0 ≤ ε)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y) (hγ : NearCurve ρ ε γ)
    {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) :
    passageTime ρ 0 (γ.toFun r) + pathCost ρ (γ.subcurve r 1 hr.1 hr.2 le_rfl) ≤
      passageTime ρ 0 y + ε := by
  have hh := passage_le_pathCost hb (γ.subcurve 0 r le_rfl hr.1 hr.2)
    ((γ.subcurve_start le_rfl hr.1 hr.2).trans h0) (γ.subcurve_end le_rfl hr.1 hr.2)
  exact ((add_le_add hh le_rfl).trans_eq (pathCost_split hm hb γ hr)).trans
    ((pathCost_near_iff hb hε γ h0 h1).mp hγ)

theorem fresh_residual (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y) (ht : t ∈ Icc 0 (Pt.lon y))
    (hu : 0 < u) (hu' : u ≤ 1) (hm : Measurable ρ)
    (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hM : (b * ‖y‖ + ε) / a ≤ u * M) (hN : b * ((b * ‖y‖ + ε) / a) ≤ u * N)
    (hm' : Measurable ρ') (hb' : ∀ z, 0 ≤ ρ' z ∧ ρ' z ≤ b) (hδ : 0 ≤ δ)
    (h : ∀ x, Pt.lon x ≤ t + v → ρ' x ≤ ρ x + δ)
    (h' : ∀ x, t + v < Pt.lon x → ρ' x ≤ ρ x) :
    let d := recordCode M N u t ρ γ
    passageTime ρ' 0 y - passageTime ρ 0 y ≤ coneResidual W c u t d ρ' +
      ε + (2 * b + 1) * u + δ * max W (v / c) := by
  intro d
  let p := firstDepth Pt.lon γ t
  let X := crossingPoint Pt.lon γ t
  let x := decodedPosition u t d
  have ht' : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0, h1]; exact ht
  have hp : p ∈ Icc (0 : ℝ) 1 := (depth_visits Pt.continuous_lon ht').1
  have he : Pt.lon (γ.toFun p) = t := (depth_visits Pt.continuous_lon ht').2.2.1
  let V := γ.subcurve p 1 hp.1 hp.2 le_rfl
  have hB := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hlo : ∀ z, 0 ≤ ρ z ∧ ρ z ≤ b := fun z => ⟨ha.le.trans (hb z).1, (hb z).2⟩
  have hhi : ∀ z, ρ' z ≤ b := fun z => (hb' z).2
  obtain ⟨hpos, hprice⟩ := decoded_record h0 h1 ht hu hm ha hb hε hγ hM hN
  have hex := (decoded_residual hal hc hW h0 h1 ht hu hu' hm ha hb hε hγ hM hN).1
  have hcost : passageTime ρ' 0 y ≤ conePrice W (coneSlope c) ρ' x +
      (b * (2 * u) + pathCost ρ' V) := by
    refine (Profiles.passageTime_triangle hm' hhi 0 x y).trans
      (add_le_add (passageTime_le_conePrice hhi hex) ?_)
    refine (Profiles.passageTime_triangle hm' hhi x X y).trans
      (add_le_add ?_ (passage_le_pathCost hhi V (γ.subcurve_start hp.1 hp.2 le_rfl)
        ((γ.subcurve_end hp.1 hp.2 le_rfl).trans h1)))
    exact (Profiles.passageTime_le_mul_dist hhi hB x X).trans
      (mul_le_mul_of_nonneg_left ((dist_comm x X).le.trans hpos) hB)
  have hs : pathCost ρ' V ≤ pathCost ρ V + δ * max W (v / c) :=
    localized_continuation hal hc (zero_le_one.trans hW) hp.1 hp.2 le_rfl he
      hm hlo hm' hb' hδ h h'
  have hu₁ : arrival ρ γ t + pathCost ρ V ≤ passageTime ρ 0 y + ε :=
    suffix_arrival_bound hm (fun z => (hb z).2) hε h0 h1 hγ hp
  have hz : |arrival ρ γ t - decodedPrice u d| ≤ u := hprice
  change _ ≤ conePrice W (coneSlope c) ρ' x - decodedPrice u d + _ + _ + _
  linarith only [hcost, hs, hu₁, (abs_le.mp hz).1]

end FPP3
