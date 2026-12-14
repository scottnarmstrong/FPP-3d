module

public import FPP3.Prism.CutPrediction
public import FPP3.Prism.SharedCut
import Mathlib.Tactic.Linarith

/-!
# Comparing later and earlier predictions with the same observations

Here the cutoff lies far enough behind both crossings that every
fresh continuation has exactly its original cost.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {a b d e W c α ε D p L Q u η : ℝ} {N J : ℕ} {y : Pt 2}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {obs : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)} {δ : ℝ}

theorem shared_cut_prediction {t : ℝ} (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (ht : t + 2 < d - W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hγ : NearCurve (convolutionDensity f σ obs.1) ε γ) (hal : Aligned γ W c α) :
    let ρ := convolutionDensity f σ obs.1
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    cutPrediction U (boxPoint s) p t f σ Q δ W c u e D₁ obs ≤
      cutPrediction U (boxPoint s) p t f σ Q δ W c u d D₀ obs + (ε + (4 * b + 2) * u) := by
  intro ρ D₀ D₁
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  refine meanPrice_compare hQ hδ hδ'
    ((measurable_sampledResidual hf hσ ha hb U (boxPoint s) p t W c u d D₀).comp
      (measurable_prodMk_left (x := obs)))
    ((measurable_sampledResidual hf hσ ha hb U (boxPoint s) p t W c u e D₁).comp
      (measurable_prodMk_left (x := obs)))
    (by positivity) ?_
  intro x
  have hh := shared_cut_compare (z := (obs,x)) hU hs hf hσ ha hb hc hW hp hp' ht hu hu'
    hε hN hJ hd he hgap h0 h1 hγ hal
  dsimp only at hh
  rw [add_assoc] at hh
  exact hh

end FPP3
