module

public import FPP3.Prism.TripCorrelation
public import FPP3.Prism.HorizontalSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translating the average over the crossing planes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions BigOperators
open Finset

namespace FPP3

variable {M i j k m : ℕ} {a b s H I D Q δ W c u n B h r t τ α ρ : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
open IsotropicVariance.Infra.WhiteNoiseProps

theorem tripCorrelation_plane (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    {h : ℕ} (hr : W ≤ 4*r) (hh' : (h:ℝ) ≤ 4*r) (hn : 100 ≤ n)
    (u : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (k : ℕ) :
    (𝔼 i ∈ planeIndices n, (tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r 1 - tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r 0 +
      signedRegret μ U s f σ Q δ W c u n Γ sel i k h r)) ≤
      ((h:ℝ) * priceRange Q δ / ((planeIndices n).card:ℝ)) / √(exposureVariance k*r) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := fun i : ℕ => priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) (-10)
  let Y := fun i : ℕ => priceAt U s f σ Q δ W c u n Γ sel k ((planeStart n+i)-h) (-10)
  have he (i : ℕ) : Y (h+i) = X i := by
    unfold Y X
    rw [show (planeStart n + ((h+i : ℕ) : ℝ)) - h = planeStart n+i by push_cast; ring]
  have hi := integrable_priceAt μ hf hσ.continuous ha hb U s hQ hδ hδ' W c u n Γ hsel k
  have hip (i : ℕ) : Integrable (X i) (μ.prod (normalVector (BoxGrid M))) := hi _ _
  have hiq (i : ℕ) : Integrable (Y i) (μ.prod (normalVector (BoxGrid M))) := hi _ _
  have hr' : 0 < r := by linarith only [hW,hr]
  have hp := (exposureVariance_bounds k).1
  have hn' := Finset.card_pos.mpr (planeIndices_nonempty hn)
  rw [planeIndices,Finset.card_range] at hn'
  have hu := finite_horizontal_bound (r := h) (d := 0) hn' (S := √(exposureVariance k*r))
    (by positivity) hip hiq
    (fun i z => priceAt_bounds hf hσ.continuous ha hb U s hQ hδ hδ' W c u n Γ sel k
      ((planeStart n+i)-h) (-10) z)
    (fun i _ => by rw [he]; simp)
  rw [zero_add] at hu
  refine le_trans (Finset.expect_le_expect fun i _ =>
    tripCorrelation_gap hμ hf hσ ha hb hU hs hD hc hW hQ hδ hδ' hr (Nat.cast_nonneg h) hh' u n Γ hsel i k) ?_
  rw [planeIndices,Finset.card_range]
  exact hu

end FPP3
