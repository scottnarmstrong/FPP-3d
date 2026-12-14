module

public import FPP3.Prism.ArcDirection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Long subarcs make positive longitudinal progress

For endpoints on the axis, closeness of chord directions and ellipticity
give comparisons with arclength that are uniform over all long subarcs.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.SlabComparison
open Real

namespace FPP3

variable {m : ℕ} {a b ε α R s t : ℝ} {γ : RectifiableCurve (Pt m)}

/-- Above arclength W, longitudinal progress is at least c per unit
length and transverse displacement at most α per unit length. -/
def Aligned (γ : RectifiableCurve (Pt m)) (W c α : ℝ) : Prop :=
  ∀ s t : ℝ, 0 ≤ s → s ≤ t → t ≤ 1 → W ≤ γ.cumulativeLength t - γ.cumulativeLength s →
    c * (γ.cumulativeLength t - γ.cumulativeLength s) ≤ Pt.lon (γ.toFun t) - Pt.lon (γ.toFun s) ∧
    ‖Pt.tr (γ.toFun t) - Pt.tr (γ.toFun s)‖ ≤ α * (γ.cumulativeLength t - γ.cumulativeLength s)

theorem aligned_mono {W V c : ℝ} (h : Aligned γ W c α) (hv : W ≤ V) :
    Aligned γ V c α := fun s t hs hst ht hlen => h s t hs hst ht (hv.trans hlen)

theorem long_chord {ρ : Pt m → ℝ} (hρ : Measurable ρ)
    (ha : 0 < a) (hb : 0 < b) (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hε : 0 ≤ ε) (he : ε ≤ 1) (hγ : NearCurve ρ ε γ) (hR : 0 ≤ R)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1)
    (hlen : 2 * (b * R + 1) ≤ a * (γ.cumulativeLength t - γ.cumulativeLength s)) :
    R ≤ dist (γ.toFun s) (γ.toFun t) ∧
      a / (2 * b) * (γ.cumulativeLength t - γ.cumulativeLength s) ≤
        dist (γ.toFun s) (γ.toFun t) := by
  have hh := nearCurve_chord hρ ha.le hab hε hγ hs hst ht
  have hn := mul_nonneg hb.le hR
  constructor
  · apply le_of_mul_le_mul_left _ hb
    linarith
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  linarith

theorem aligned_of_direction {ρ : Pt m → ℝ} (hρ : Measurable ρ)
    (ha : 0 < a) (hb : 0 < b) (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hε : 0 ≤ ε) (he : ε ≤ 1) (hγ : NearCurve ρ ε γ) (hR : 0 ≤ R)
    (hα : 0 ≤ α) {W : ℝ} (hW : 2 * (b * R + 1) ≤ a * W)
    (hdir : ∀ s t : ℝ, 0 ≤ s → s ≤ t → t ≤ 1 →
      R ≤ dist (γ.toFun s) (γ.toFun t) → R ≤ dist (γ.toFun 0) (γ.toFun t) →
      ‖direction (γ.toFun t - γ.toFun s) - e₁‖ ≤ min α (1 / 2)) :
    Aligned γ W (a / (4 * b)) α := by
  intro s t hs hst ht hlen
  have hL := hW.trans (mul_le_mul_of_nonneg_left hlen ha.le)
  obtain ⟨hd, hch⟩ := long_chord hρ ha hb hab hε he hγ hR hs hst ht hL
  have hp := (long_chord hρ ha hb hab hε he hγ hR le_rfl (hs.trans hst) ht
    (hL.trans (mul_le_mul_of_nonneg_left
      (sub_le_sub_left (γ.monotone_cumulativeLength hs) _) ha.le))).1
  have hh := hdir s t hs hst ht hd hp
  have hl := lon_lower_of_direction_close (hh.trans (min_le_right _ _))
  have hu := tr_upper_of_direction_close (hh.trans (min_le_left _ _))
  rw [← dist_eq_norm, dist_comm] at hl hu
  constructor
  · change _ ≤ Pt.lon (γ.toFun t - γ.toFun s)
    refine le_trans ?_ hl
    have hx : a / (4 * b) = (1 - 1 / 2) * (a / (2 * b)) := by ring
    rw [hx, mul_assoc]
    exact mul_le_mul_of_nonneg_left hch (by norm_num)
  exact hu.trans (mul_le_mul_of_nonneg_left (dist_le_arc γ hs hst ht) hα)

end FPP3
