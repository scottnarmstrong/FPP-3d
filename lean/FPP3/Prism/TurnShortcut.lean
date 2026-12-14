module

public import FPP3.Prism.TurnScale
public import FPP3.Prism.MotionDeviation
import Mathlib.Tactic.Linarith

/-!
# A large signed coordinate permits a shortcut
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Real

namespace FPP3

theorem turn_shortcut {a b c n t D W z : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hn : 0 < n) (ht : n / 3 ≤ t) (ht' : t ≤ n / 2) (hl : 2 ≤ t)
    (hD : 1 ≤ D) (hd : D ≤ turnSlope a b ^ 2 * n) (hW : W ≤ D)
    (i : Fin 2) (hz : |z| = 1) :
    ∃ g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2, ∀ γ : RectifiableCurve (Pt 2),
      γ.toFun 0 = 0 → γ.toFun 1 = n • e₁ → Aligned γ W c (a / (8 * b)) →
      4 * turnFactor a b c * √(n * D) ≤ z * Pt.tr (crossingPoint Pt.lon γ t) i →
      MotionShortcut a b t D g h γ := by
  obtain ⟨s, hs, hs', hscale, hsD⟩ := turn_sine ha hb hn (zero_lt_one.trans_le hD) hd
  obtain ⟨hs₁, hs₂⟩ := turnSlope_bound hb hs'
  have hw : |s * z| = s := by rw [abs_mul, abs_of_pos hs, hz, mul_one]
  obtain ⟨g, h, h0, h1, hg, hh, hL, hR, hturn⟩ := matched_turns i hn ht ht' hl hw hs₁
  refine ⟨g, h, ?_⟩
  intro γ hγ hγ' hal hy
  let p := firstDepth Pt.lon γ t
  let G := s * z * Pt.tr (γ.toFun p) i / 4
  have hp := depth_visits (γ := γ) Pt.continuous_lon
    (show t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) by
      rw [hγ, hγ', Pt.lon_zero, Pt.lon_smul, Pt.lon_e₁, mul_one]
      constructor <;> linarith)
  have hK : turnFactor a b c * D ≤ G := turn_shift_scale hs.le hsD hy
  obtain ⟨hDG, hgap, hbig, hsave⟩ := turnFactor_bounds ha hc hD hK
  obtain ⟨hshiftL, hshiftR, htr⟩ := hturn (γ.toFun p) hp.2.2.1 (hscale.le.trans hDG)
  rw [← hγ, ← hγ'] at hL hR
  have he₀ : g (γ.toFun 0) = γ.toFun 0 := by rw [hγ, h0]
  have he₁ : h (γ.toFun 1) = γ.toFun 1 := by rw [hγ', h1]
  obtain ⟨U, V, hU, hV, hu, hv, hcost⟩ := motion_saving he₀ he₁ hal hp.1 hp.2.2.1 hg hh
    (by positivity) hL hR hshiftL hshiftR htr (hW.trans hDG) hc
    (zero_le_one.trans (hD.trans hDG)) hgap ha.le hb.le hbig hs₂
  exact ⟨U, V, hU, hV, hu, hv, fun ρ hm hab =>
    (add_le_add le_rfl hsave).trans (hcost ρ hm hab)⟩

end FPP3
