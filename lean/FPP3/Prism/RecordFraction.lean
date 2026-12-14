module

public import FPP3.Prism.CutPrediction
public import FPP3.Prism.FractionBudget
public import FPP3.Prism.ConditionalSaturation
public import FPP3.Prism.SampledTaylor
import Mathlib.Tactic.Linarith

/-!
# The exceptional fraction at one selected crossing

For the ordinary product conditional law, saturation errors are uniform in
the crossing. The only remaining term is the small-denominator probability
at the observed record.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {a b t W c α ε D p L Q δ u B : ℝ} {N J : ℕ} {y : Pt 2}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))}

theorem record_fraction_error (hμ : IsWhiteNoise id μ)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ) (hd : ∀ z, |deriv σ z| ≤ D)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hB : 100 ≤ B)
    (hQ : B ^ 1100 ≤ Q) (hδ : 0 < δ) (hδ' : δ ≤ 1 / B ^ 1100)
    (hv : variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ ≤ B ^ 2)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (ht : t ∈ Icc 0 (Pt.lon y)) (hG : MeasurableSet G) (hsel : Measurable sel)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hG' : μ.real Gᶜ ≤ 1 / B ^ 1100)
    (hL' : 6 * (Fintype.card (BoxGrid M) : ℝ) * exp (-(L ^ 2) / 2) ≤ 1 / B ^ 1100)
    (herr : ε + (2 * b + 1) * u + D * (3 * √p * L * (H * ∫ x, f x)) * max W (12 / c)
      ≤ Q / 20) :
    let d := fun ν => recordCode N J u t (convolutionDensity f σ ν) (Γ (sel ν))
    let C := boxPoint (M := M) s
    let R := normalVector (BoxGrid M)
    (∫ z, cutFraction U C p f σ Q δ W c u t (d z.1) z ^ 2 ∂μ.prod R) ≤
      (μ.prod R).real {z | recordDenominator U (cutLeft C p (t+10)) (cutRight C p (t+10))
        f σ Q δ W c u t (d z.1) z < 1 / B ^ 960} + 1 / B ^ 50 := by
  intro d C R
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hB' : 1 ≤ B := by linarith
  have hBp := zero_lt_one.trans_le hB'
  have hq := (pow_pos hBp _).trans_le hQ
  have hδ₁ := hδ'.trans (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hB'))
  rw [div_one] at hδ₁
  have htau : 0 < 1 / B ^ 960 := by positivity
  have hsat := conditional_saturation hμ hU hs hf hpos hσ hd ha hb hc hW hp hp' hL hu hu'
    hε hq hN hJ ht hG hsel hg herr
  refine (cutFraction_integral (μ := μ) hf hσ.continuous ha hb U C p Q hδ hδ₁ W c u t
    (recordCode_measurable hf hσ.continuous ha hb hsel Γ N J u t) htau).trans (add_le_add le_rfl ?_)
  exact (div_le_div_of_nonneg_right (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left hsat (by norm_num))) htau.le).trans (fraction_budget hB hδ' hG' hL' hQ hv)

end FPP3
