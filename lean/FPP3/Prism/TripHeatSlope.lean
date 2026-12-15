module

public import FPP3.Prism.TripHeatShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The dyadic heat slope budget on one column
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

theorem trip_slope_budget (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hsel : Measurable sel) (hG : MeasurableSet G)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (ht : ∀ i ∈ planeIndices n, (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hd : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (planeStart n+i)-(β*(rowRadius n j k : ℝ)) ∈ Icc 0 (Pt.lon y))
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hsize : ∀ j ∈ Finset.range (J+1), √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : ∀ j ∈ Finset.range (J+1), rowSize n j ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hdepth : J ≤ scaleCount n)
    (hint : ∃ d : ℕ, β = d)
    (hcontact : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j ≤ (1/((scaleCount n):ℝ)^2))
    (hshift : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (β*(rowRadius n j k : ℝ))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hfraction : ∀ k ∈ exposureLevels n, (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤ (planeIndices n).card*((scaleCount n):ℝ))
    (hregret : (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k))) ≤ 1)
    (hm : m ≤ youngLevel n) (d : ℕ) :
    √(exposureVariance m * exposureVariance d) * (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixSlope μ U l f σ Q δ W c u n Γ sel G (planeStart n+i) β m j k d) ≤
      arrayVolume n * (slopeBudget η θ * ((m:ℝ)+1)^2) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hk' (k : ℕ) (h : k ∈ exposureLevels n) : 0 < k := by
    have := (mem_exposureLevels.mp h).1
    omega
  have hh := Finset.sum_le_sum (s := planeIndices n) fun i hi =>
    Finset.sum_le_sum (s := exposureLevels n) fun k h =>
    Finset.sum_le_sum (s := Finset.range (J+1)) fun j hj =>
      prefixSlope_weighted hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu'
        hN hJ (hd i hi k h j hj) hA hz hε hε' (ht i hi) hg hsel hG
        (hsmall k h j hj) hm hβ hβ' (hk k h) (hk' k h) (hsize j hj) (hQ' j hj) hchoice d
  have hr := trip_regret_budget hn hK hregret
  have hs := trip_shift_budget μ hf hσ.continuous ha hb hsel hδ hδ' hn hK hdepth hint
    hcontact hshift hfraction
  obtain ⟨hp,hp'⟩ := exposureVariance_bounds d
  have hi := trip_information_budget hμ hU hf hσ.continuous ha hb hsel hp hp' hdepth hK hinfo m
  simp only [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.sum_div] at hh hs
  exact slopeBudget_bound hchoice.2.2.2.1 hchoice.1 (arrayVolume_nonneg n) hh hr hs hi

end FPP3
