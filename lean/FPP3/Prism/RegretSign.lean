module

public import FPP3.Prism.MeanCharges
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A signed estimate suffices because the negative part is controlled
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}

theorem regretAt_contact (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : t-h ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ h)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (k : ℕ)
    (obs : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    -contactError (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ G A obs ≤ regretAt U l f σ Q δ W c u n Γ sel k t h obs := by
  have hp := exposureVariance_bounds k
  have hh := prediction_regret (d := t-h) (e := t) hU hl hf hpos hσ hD ha hb hc hW
    hp.1.le hp.2 hL hQ hδ hδ' hu hu' hε hε' hN hJ hd ht (by linarith only [hgap])
    hA hz hg obs
  unfold regretAt priceAt
  rw [sub_neg_eq_add]
  exact hh

theorem regretAt_contact_nonneg (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : t-h ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ h)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hsel : Measurable sel) (hG : MeasurableSet G) (k : ℕ) :
    0 ≤ (∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t h obs ∂μ.prod (normalVector (BoxGrid M))) + meanContact μ f b c W ε u D H L Q δ G A k := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hi := integrable_regretAt μ hf hσ.continuous ha hb U l hQ hδ hδ' W c u n Γ hsel k t h
  have hj := contactError_integrable μ (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ hG hA
  unfold meanContact
  rw [← integral_add hi hj]
  exact integral_nonneg fun obs => by simp only [Pi.zero_apply]; linarith only [regretAt_contact hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg k obs]

theorem regretAt_abs_contact (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : t-h ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ h)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hsel : Measurable sel) (hG : MeasurableSet G) (k : ℕ) :
    (∫ obs, |regretAt U l f σ Q δ W c u n Γ sel k t h obs| ∂μ.prod (normalVector (BoxGrid M))) ≤
      (∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t h obs ∂μ.prod (normalVector (BoxGrid M))) + 2*meanContact μ f b c W ε u D H L Q δ G A k := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hi := integrable_regretAt μ hf hσ.continuous ha hb U l hQ hδ hδ' W c u n Γ hsel k t h
  have hj := contactError_integrable μ (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ hG hA
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have he := (abs_nonneg _).trans (hD 0).1
  have hh := drawError_nonneg he hU.2.1.le (integral_nonneg (μ := volume) hpos)
    (exposureVariance k) hL (sqrt_nonneg (exposureVariance k))
  have hc' := contactError_nonneg (cutError_nonneg hb' hc hW hε hu.le hh) hQ hδ hδ' G A
  unfold meanContact
  rw [← integral_const_mul,← integral_add hi (hj.const_mul _)]
  exact integral_mono hi.abs (hi.add (hj.const_mul _)) fun obs =>
    abs_le.mpr ⟨by linarith only [regretAt_contact hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg k obs],by linarith only [hc' obs]⟩

end FPP3
