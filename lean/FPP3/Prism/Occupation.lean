module

public import FPP3.InitialSegment
import Mathlib.Tactic.Linarith

/-!
# Occupation by a near minimizer

It suffices to find one good competitor for the original metric at any
tolerance small compared with the improvement. The competitor need not
minimize either cost, and it need not be sampled measurably.
-/

@[expose] public section

open MeasureTheory IsotropicVariance Set
open scoped ENNReal

namespace FPP3

/-- A competitor with excess cost at most ε spends at least arclength L in U. -/
def Visits {m : ℕ} (ρ : Pt m → ℝ) (x y : Pt m) (ε L : ℝ) (U : Set (Pt m)) : Prop :=
  ∃ γ : RectifiableCurve (Pt m), γ.toFun 0 = x ∧ γ.toFun 1 = y ∧
    γ.cost (fun z => ENNReal.ofReal (ρ z)) ≤
      Infra.Measurability.passageTime (fun z => ENNReal.ofReal (ρ z)) x y + ENNReal.ofReal ε ∧
    ∃ J : Set ℝ, MeasurableSet J ∧ ENNReal.ofReal L ≤ γ.arcLengthMeasure J ∧
      ∀ t ∈ J, γ.toFun t ∈ U

/-- A uniform decrease on U saves the corresponding occupation cost, up to ε. -/
theorem passageTime_occupation_gain {m : ℕ} {x y : Pt m} {M δ L ε : ℝ}
    {ρ σ : Pt m → ℝ} {U : Set (Pt m)}
    (hρ : ∀ z, 0 ≤ ρ z) (hσ : ∀ z, σ z ≤ M) (h : ∀ z, ρ z ≤ σ z)
    (hδ : 0 ≤ δ) (hL : 0 ≤ L) (hε : 0 ≤ ε)
    (hU : ∀ z ∈ U, δ + ρ z ≤ σ z) (hv : Visits σ x y ε L U) :
    δ * L - ε + passageTime ρ x y ≤ passageTime σ x y := by
  obtain ⟨γ, h0, h1, hc, J, hJ, hlen, hseg⟩ := hv
  let p := fun z => ENNReal.ofReal (ρ z)
  let q := fun z => ENNReal.ofReal (σ z)
  have hfin {f : Pt m → ℝ≥0∞} (hf : ∀ z, f z ≤ ENNReal.ofReal M) :
      Infra.Measurability.passageTime f x y ≠ ⊤ :=
    ne_top_of_le_ne_top (ENNReal.mul_ne_top ENNReal.ofReal_ne_top (edist_ne_top _ _))
      (Infra.Measurability.passageTime_le_edist hf x y)
  have hp := hfin (f := p) (fun z => ENNReal.ofReal_le_ofReal ((h z).trans (hσ z)))
  have hq := hfin (f := q) (fun z => ENNReal.ofReal_le_ofReal (hσ z))
  let f : ℝ → ℝ≥0∞ := J.indicator (fun _ => ENNReal.ofReal δ)
  have hf : Measurable f := measurable_const.indicator hJ
  have hmass : ENNReal.ofReal (δ * L) ≤ ∫⁻ s, f s ∂γ.arcLengthMeasure := by
    dsimp [f]
    rw [lintegral_indicator hJ, setLIntegral_const, ENNReal.ofReal_mul hδ]
    exact mul_le_mul_right hlen _
  have hx : ENNReal.ofReal (δ * L) + Infra.Measurability.passageTime p x y ≤
      Infra.Measurability.passageTime q x y + ENNReal.ofReal ε := by
    refine le_trans (add_le_add hmass (Infra.Measurability.passageTime_le_cost p γ h0 h1)) ?_
    refine le_trans ?_ hc
    rw [RectifiableCurve.cost, ← lintegral_add_left hf]
    apply lintegral_mono
    intro t
    change f t + ENNReal.ofReal (ρ (γ.toFun t)) ≤ ENNReal.ofReal (σ (γ.toFun t))
    by_cases ht : t ∈ J
    · rw [show f t = ENNReal.ofReal δ from indicator_of_mem ht _, ← ENNReal.ofReal_add hδ (hρ _)]
      exact ENNReal.ofReal_le_ofReal (hU _ (hseg t ht))
    · rw [show f t = 0 from indicator_of_notMem ht _, zero_add]
      exact ENNReal.ofReal_le_ofReal (h _)
  have hh := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨hq, ENNReal.ofReal_ne_top⟩) hx
  rw [ENNReal.toReal_add ENNReal.ofReal_ne_top hp,
    ENNReal.toReal_add hq ENNReal.ofReal_ne_top, ENNReal.toReal_ofReal hε,
    ENNReal.toReal_ofReal (mul_nonneg hδ hL)] at hh
  rw [sub_add_eq_add_sub]
  exact sub_le_iff_le_add.mpr hh

theorem passageTime_mono {m : ℕ} {x y : Pt m} {M : ℝ} {ρ σ : Pt m → ℝ}
    (hρ : ∀ z, 0 ≤ ρ z) (hσ : ∀ z, σ z ≤ M) (h : ∀ z, ρ z ≤ σ z) :
    passageTime ρ x y ≤ passageTime σ x y := by
  simpa only [zero_mul, zero_add] using passageTime_initial_gain le_rfl le_rfl
    (dist_nonneg (x := x) (y := y)) hρ hσ h (fun z _ => by rw [zero_add]; exact h z)

end FPP3
