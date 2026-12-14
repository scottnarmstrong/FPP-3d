module

public import FPP3.Prism.ChangeExpectations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Row comparison for actual and redrawn prices

Both estimates hold with an arbitrary positive tilt. Once the mean
information bound over the planes is inserted, choose the tilt on
the scale of the square root of the information per level.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}

theorem actual_change_row (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hA : A ≤ t+10) (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    {I : Finset ℕ} {K : ℕ} (hI : I ⊆ Finset.range K)
    {B E r : ℕ → ℝ} (h : ∀ k ∈ I, E k ≤ B k) (h' : ∀ k ∈ I, B k ≤ A)
    (hr : ∀ k ∈ I, W ≤ 4*r k) (hE : ∀ k ∈ I, t - 4*r k ≤ E k)
    (u : ℝ) {τ : ℝ} (hτ : 0 < τ) :
    (∑ k ∈ I, abs (actualChangeMean μ ψ U C (exposureVariance k) (B k) (E k)
      (√(exposureVariance k*r k)) f σ Q δ W c u t R -
      freshChangeMean μ ψ U C (exposureVariance k) A (B k) (E k)
      (√(exposureVariance k*r k)) f σ Q δ W c u t R)) ≤
      8 * recordInformation μ (symbolMass μ (crossingInfo 1 t 12) R univ) / τ +
        K * ((π/2)^2 * (4 * stripEnergy f a b c D 4) * τ) := by
  refine le_trans ?_ (reference_row_transport hμ hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hA hψ hψ₀ hd hI h h' hr hE (fun _ => univ) u hτ)
  apply Finset.sum_le_sum
  intro k hk
  have hp := exposureVariance_bounds k
  have hr' : 0 < r k := by linarith only [hW,hr k hk]
  have hv := sqrt_pos_of_pos (mul_pos hp.1 hr')
  rw [actual_change_discrepancy hμ hf hσ.continuous ha hb hU hu hA hp.1.le hp.2
    (h k hk) (h' k hk) hv hQ hδ hδ' hψ hψ₀ hd W c u]

theorem redrawn_change_row (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hA : A ≤ t+10) (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    {I : Finset ℕ} {K : ℕ} (hI : I ⊆ Finset.range K)
    {B E r : ℕ → ℝ} (h : ∀ k ∈ I, E k ≤ B k) (h' : ∀ k ∈ I, B k ≤ A)
    (hr : ∀ k ∈ I, W ≤ 4*r k) (hE : ∀ k ∈ I, t - 4*r k ≤ E k)
    {S : ℕ → Finset ι} (hs : ∀ k ∈ I, ∀ i ∈ S k, E k < Pt.lon (C i) ∧ Pt.lon (C i) ≤ B k)
    (u : ℝ) {τ : ℝ} (hτ : 0 < τ) :
    (∑ k ∈ I, abs (redrawnChangeMean (S k) μ ψ U C (exposureVariance k) (B k) (E k)
      (√(exposureVariance k*r k)) f σ Q δ W c u t R -
      freshChangeMean μ ψ U C (exposureVariance k) A (B k) (E k)
      (√(exposureVariance k*r k)) f σ Q δ W c u t R)) ≤
      8 * recordInformation μ (symbolMass μ (crossingInfo 1 t 12) R univ) / τ +
        K * ((π/2)^2 * (4 * stripEnergy f a b c D 4) * τ) := by
  refine le_trans ?_ (reference_row_transport hμ hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hA hψ hψ₀ hd hI h h' hr hE
    (fun k => (S k : Set ι)ᶜ) u hτ)
  apply Finset.sum_le_sum
  intro k hk
  have hp := exposureVariance_bounds k
  have hr' : 0 < r k := by linarith only [hW,hr k hk]
  have hv := sqrt_pos_of_pos (mul_pos hp.1 hr')
  rw [redrawn_change_discrepancy hμ hf hσ.continuous ha hb hU hu hA hp.1.le hp.2
    (h k hk) (h' k hk) hv hQ hδ hδ' hψ hψ₀ hd W c u (hs k hk)]

end FPP3
