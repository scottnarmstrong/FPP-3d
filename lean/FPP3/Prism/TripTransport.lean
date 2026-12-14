module

public import FPP3.Prism.TripChange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing the actual and fresh row averages
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

theorem trip_actual_transfer (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hB : 1 ≤ log B) (hsel : Measurable sel)
    (hJ : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card * (12 + 1600 * log B))
    (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    {h r : ℕ → ℝ} (hr : ∀ k ∈ exposureLevels n, W ≤ 4*r k)
    (hh : ∀ k ∈ exposureLevels n, 0 ≤ h k ∧ h k ≤ 3*r k) :
    abs (rowAverage n (fun i k => tripActual μ ψ U s f σ Q δ W c u n Γ sel i k (h k) (r k)) -
      rowAverage n (fun i k => tripFresh μ ψ U s f σ Q δ W c u n Γ sel i k (h k) (r k))) ≤
      rowCharge f a b c D * rowTilt n B := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 4)
  have hL : 0 ≤ (π/2)^2 * (4 * stripEnergy f a b c D 4) := by positivity
  refine row_average_error hn hK hB hL hJ ?_
  intro i _
  let t := planeStart n + i
  have hd : ∀ j, MeasurableSet {w | tripCode f σ n u Γ sel i w = j} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  exact actual_change_row (t := t) (A := t+10) (B := fun k => t-h k)
    (E := fun k => t-(h k+r k)) (r := r)
    hμ hf hσ ha hb (cellFamily_orthogonal hU) (cellFamily_support_one hU hs)
    hD hc hW hQ hδ hδ' le_rfl hψ hψ₀ hd (exposureLevels_range hK)
    (fun k hk => by linarith only [hr k hk,hW]) (fun k hk => by linarith only [(hh k hk).1])
    hr (fun k hk => by linarith only [(hh k hk).2]) u (rowTilt_pos hK hB)

theorem trip_redrawn_transfer (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hB : 1 ≤ log B) (hsel : Measurable sel)
    (hJ : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card * (12 + 1600 * log B))
    (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    {r : ℕ → ℝ} (hr : ∀ k ∈ exposureLevels n, W ≤ 4*r k) :
    abs (rowAverage n (fun i k => tripRedrawn μ ψ U s f σ Q δ W c u n Γ sel i k (r k)) -
      rowAverage n (fun i k => tripFresh μ ψ U s f σ Q δ W c u n Γ sel i k (r k) (r k))) ≤
      rowCharge f a b c D * rowTilt n B := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 4)
  have hL : 0 ≤ (π/2)^2 * (4 * stripEnergy f a b c D 4) := by positivity
  refine row_average_error hn hK hB hL hJ ?_
  intro i _
  let t := planeStart n + i
  have hd : ∀ j, MeasurableSet {w | tripCode f σ n u Γ sel i w = j} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  have hp (k) (hk : k ∈ exposureLevels n) : 0 < r k := by linarith only [hr k hk,hW]
  exact redrawn_change_row (t := t) (A := t+10) (B := fun k => t-r k)
    (E := fun k => t-(r k+r k)) (r := r) (S := fun k => middleStrip (boxPoint s) t (r k))
    hμ hf hσ ha hb (cellFamily_orthogonal hU) (cellFamily_support_one hU hs)
    hD hc hW hQ hδ hδ' le_rfl hψ hψ₀ hd (exposureLevels_range hK)
    (fun k hk => by linarith only [hp k hk]) (fun k hk => by linarith only [hp k hk])
    hr (fun k hk => by linarith only [hp k hk]) (fun k hk => middleStrip_between (hp k hk))
    u (rowTilt_pos hK hB)

end FPP3
