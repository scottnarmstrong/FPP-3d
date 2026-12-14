module

public import FPP3.Prism.CutPrediction
import Mathlib.Tactic.Linarith

/-!
# Moving a fresh comparison through the logarithm

The original and perturbed observations can differ. The bad event
is measured over the same fresh vector in both predictions.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}

theorem cut_transfer (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2} {d e p v r : ℝ}
    {D₀ D₁ : CrossingRecord N J} {z z' : WhiteNoiseConfig (Pt 2) × (ι → ℝ)}
    {A : Set (Drawing ι)} (hA : MeasurableSet A) (hr : 0 ≤ r) (hv : |v| ≤ Q / 4)
    (h : ∀ y, (z,y) ∉ A →
      sampledResidual U C p d f σ W c u e D₁ (z',y) ≤
        sampledResidual U C p (d+10) f σ W c u d D₀ (z,y) + v + r) :
    cutPrediction U C p d f σ Q δ W c u e D₁ z' ≤
      cutPrediction U C p (d+10) f σ Q δ W c u d D₀ z +
      (v + 2 * cutFraction U C p f σ Q δ W c u d D₀ z * |v|) + r +
      Q * (4 * fiberMass (normalVector ι) A z / δ) :=
  meanPrice_contact hQ hδ hδ'
    ((measurable_sampledResidual hf hσ ha hb U C p (d+10) W c u d D₀).comp
      (measurable_prodMk_left (x := z)))
    ((measurable_sampledResidual hf hσ ha hb U C p d W c u e D₁).comp
      (measurable_prodMk_left (x := z')))
    hr hv (hA.preimage (measurable_prodMk_left (x := z))) h

theorem cut_gain (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2} {d e p v r : ℝ}
    {D₀ D₁ : CrossingRecord N J} {z z' : WhiteNoiseConfig (Pt 2) × (ι → ℝ)}
    {A : Set (Drawing ι)} (hA : MeasurableSet A) (hr : 0 ≤ r) (hv : 0 ≤ v) (hv' : v ≤ Q / 4)
    (ha' : cutFraction U C p f σ Q δ W c u d D₀ z ≤ 1 / 8)
    (herr : r + Q * (4 * fiberMass (normalVector ι) A z / δ) ≤ v / 4)
    (h : ∀ y, (z,y) ∉ A →
      sampledResidual U C p d f σ W c u e D₁ (z',y) ≤
        sampledResidual U C p (d+10) f σ W c u d D₀ (z,y) - v + r) :
    cutPrediction U C p d f σ Q δ W c u e D₁ z' ≤
      cutPrediction U C p (d+10) f σ Q δ W c u d D₀ z - v / 2 := by
  have hh := cut_transfer (D₀ := D₀) (D₁ := D₁) (z' := z') hf hσ ha hb hQ hδ hδ'
    hA hr (v := -v) (by rwa [abs_neg,abs_of_nonneg hv]) h
  rw [abs_neg,abs_of_nonneg hv] at hh
  linarith only [hh,herr,mul_le_mul_of_nonneg_right ha' hv]

end FPP3
