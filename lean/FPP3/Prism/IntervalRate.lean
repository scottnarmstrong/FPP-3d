module

public import FPP3.Prism.IntervalProxy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounding the signed contribution of a single age interval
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

theorem interval_rate (hμ : IsWhiteNoise id μ)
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
    (hsel : Measurable sel) (hG : MeasurableSet G)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hh : h = β * (rowRadius n j k : ℝ)) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hsize : √(stripEnergy f a b c D (4*blockRadius n m j k)) * √(exposureVariance k) ≤ Q/4)
    (hQ' : √(blockRadius n m j k*(τ^4*exposureVariance k)) ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η) :
    -(4*τ/√(rowRadius n j k : ℝ))*priceDriftBlock μ (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (t-h)
      (exposureVariance k) (τ^4*exposureVariance k) (driftStrip (boxPoint l) t n h (rowRadius n j k) m) f σ Q δ W c u t ≤
      ageWeight m*((((∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t h obs ∂μ.prod (normalVector (BoxGrid M))) + meanContact μ f b c W ε u D H L Q δ G A k) / √(exposureVariance k*(rowRadius n j k : ℝ)) +
        meanFractionSq μ U l f σ Q δ W c u n Γ sel k (t-h))/16 + prefixCharge μ U l f σ u n Γ sel G t (τ^4) β η θ m j k) := by
  have hr : 0 < (rowRadius n j k : ℝ) := by unfold rowRadius firstRadius; positivity
  have hη := hchoice.2.2.2.1
  have ht' := hchoice.1
  have hP := prefixProxy_nonneg μ U l f σ u n Γ sel G t (τ^4) β m j k
  have hD' := prefixEnergy_nonneg μ U l f σ u n Γ sel t (pow_nonneg hτ.1.le 4) β m j k
  have hI := prefixInformation_nonneg μ U l f σ u n Γ sel t (τ^4) m j k
  have hF := meanFractionSq_nonneg μ U l f σ Q δ W c u n Γ sel k (t-h)
  have hx := interval_slope hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hsel hG hsmall hm hβ hβ' hh hτ hsize hQ' hchoice
  rw [add_assoc] at hx
  have hz := interval_proxy hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hQ hδ hδ' n u hh hτ hη m
  have he := age_absorption (m := m) hr (blockRadius_pos n m j k) rfl
    (exposureVariance_bounds k).1 hτ rfl hη hP hD' (add_nonneg hF (div_nonneg hI ht'.le)) hx hz
  refine he.trans_eq ?_
  unfold prefixCharge
  ring

end FPP3
