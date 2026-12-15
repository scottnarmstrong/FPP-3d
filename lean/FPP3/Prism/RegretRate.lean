module

public import FPP3.Prism.IntervalSum
public import FPP3.Prism.CorrelationBoundary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise comparison of the absolute regret and the signed derivative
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

theorem absorb_signed_rate {a s d x c f q : ℝ} (hd : 0 ≤ d)
    (ha : a ≤ s+2*c) (hx : -x ≤ ((s+c)/d+f)/2+q) :
    (a/d)/2 ≤ s/d + x + ((3/2)*(c/d)+f/2)+q := by
  have hh := div_le_div_of_nonneg_right ha hd
  rw [add_div,mul_div_assoc] at hh
  rw [add_div s c] at hx
  linarith only [hh,hx]

theorem tripRegret_rate (hμ : IsWhiteNoise id μ)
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
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hh : h = β * (rowRadius n j k : ℝ)) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hk : firstDepthIndex n ≤ k)
    (hsize : √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : rowSize n j ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η) {i : ℕ} (ht' : t = (planeStart n+i)) :
    tripRegret μ U l f σ Q δ W c u n Γ sel i k h (rowRadius n j k : ℝ) / 2 ≤
      signedRegret μ U l f σ Q δ W c u n Γ sel i k h (rowRadius n j k : ℝ) + 4*τ^3*tripRate μ U l f σ Q δ W c u n Γ sel i k h (rowRadius n j k : ℝ) (1-τ^4) +
        ((3/2)*(meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j) +
          meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-h)/2) + driftCharge μ U l f σ u n Γ sel G (planeStart n+i) (τ^4) β η θ j k := by
  subst t
  have hh' := interval_sum hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hsel hG hsmall hβ hβ' hh hτ hk hsize hQ' hchoice
  have hu'' := regretAt_abs_contact hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hsel hG k
  unfold tripRegret signedRegret
  simp only [abs_div,abs_of_nonneg (sqrt_nonneg _),integral_div]
  rw [← rowSize_eq hk]
  exact absorb_signed_rate (sqrt_nonneg _) hu'' hh'

end FPP3
