module

public import FPP3.Prism.DyadicSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise charge for the normalized slope error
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
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators

theorem prefixSlope_weighted (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : (planeStart n+i)-(β*(rowRadius n j k : ℝ)) ∈ Icc 0 (Pt.lon y))
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hsel : Measurable sel) (hG : MeasurableSet G)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hk : firstDepthIndex n ≤ k) (hk' : 0 < k)
    (hsize : √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : rowSize n j ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η)
    (d : ℕ) :
    η/2 * (√(exposureVariance m * exposureVariance d) * (prefixSlope μ U l f σ Q δ W c u n Γ sel G (planeStart n+i) β m j k d)) ≤
      tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k) +
      (meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j + meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-(β*(rowRadius n j k : ℝ)))) +
      prefixInformation μ U l f σ u n Γ sel (planeStart n+i) (exposureVariance d) m j k / θ := by
  have hh := prefixSlope_dyadic hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hA hz hε hε' ht hg hsel hG hsmall hm hβ hβ' hk hk' hsize hQ' hchoice d
  have hz : 0 ≤ meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-(β*(rowRadius n j k : ℝ))) +
      prefixInformation μ U l f σ u n Γ sel (planeStart n+i) (exposureVariance d) m j k / θ :=
    add_nonneg (meanFractionSq_nonneg _ _ _ _ _ _ _ _ _ _ _ _ _ _ _)
      (div_nonneg (prefixInformation_nonneg _ _ _ _ _ _ _ _ _ _ _ _ _ _) hchoice.1.le)
  rw [add_assoc] at hh
  have hx := heatScale_charge hk hh hz
  rw [add_div,mul_left_comm] at hx
  have hr : (∫ obs, regretAt U l f σ Q δ W c u n Γ sel k (planeStart n+i) (β*(rowRadius n j k : ℝ)) obs ∂μ.prod (normalVector (BoxGrid M))) / rowSize n j ≤
      tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k) := by
    rw [← rowSize_eq hk, ← integral_div]
    exact (le_abs_self _).trans abs_integral_le_integral_abs
  refine hx.trans ?_
  simp only [add_assoc]
  exact add_le_add_left hr _

end FPP3
