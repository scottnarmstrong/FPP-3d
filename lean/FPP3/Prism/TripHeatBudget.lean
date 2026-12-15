module

public import FPP3.Prism.TripHeatSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Heat moment of a column of normalized price remainders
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

theorem trip_heat_budget (hμ : IsWhiteNoise id μ)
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
    (hψ : 1 ≤ ψ) (hψβ : ψ ≤ β) (hβ' : β ≤ 4)
    (ht : ∀ i ∈ planeIndices n, (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hd : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (planeStart n+i)-(β*(rowRadius n j k : ℝ)) ∈ Icc 0 (Pt.lon y))
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hsize : ∀ j ∈ Finset.range (J+1), √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : ∀ j ∈ Finset.range (J+1), rowSize n j ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hdepth : J ≤ scaleCount n)
    (hint : ∃ d : ℕ, β = d) (hint' : ∃ d : ℕ, ψ = d)
    (hcontact : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j ≤ (1/((scaleCount n):ℝ)^2))
    (hshift : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (β*(rowRadius n j k : ℝ))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hfraction : ∀ k ∈ exposureLevels n, (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤ (planeIndices n).card*((scaleCount n):ℝ))
    (hregret : (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k))) ≤ 1)
    (hregret' : (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => tripRegret μ U l f σ Q δ W c u n Γ sel i k (ψ*(rowRadius n j k : ℝ)) (rowRadius n j k))) ≤ 1)
    (hm : m ≤ youngLevel n) (hd' : 0 < d)
    (hs : SquareTilt (remainderBound (stripEnergy f a b c D 1)) ξ) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), meanHeatMoment (μ.prod (normalVector (BoxGrid M)))
      (tripRemainder U l f σ Q δ W c u n Γ sel (planeStart n+i) ψ β j k) (driftStrip (boxPoint l) (planeStart n+i) n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m) d) ≤
      arrayVolume n * (heatBudget (stripEnergy f a b c D 1) η θ ξ) * (((m:ℝ)+d+1)^2 * √(exposureVariance m / exposureVariance d)) := by
  have hβ := hψ.trans hψβ
  have hψ' := hψβ.trans hβ'
  have hcmp (j k : ℕ) : (ψ*(rowRadius n j k : ℝ)) ≤ (β*(rowRadius n j k : ℝ)) :=
    mul_le_mul_of_nonneg_right hψβ (by positivity)
  have he (i) (hi : i ∈ planeIndices n) (k) (hk : k ∈ exposureLevels n)
      (j) (hj : j ∈ Finset.range (J+1)) :
      (planeStart n+i)-(ψ*(rowRadius n j k : ℝ)) ∈ Icc 0 (Pt.lon y) := by
    refine ⟨le_trans (hd i hi k hk j hj).1 (sub_le_sub_left (hcmp j k) _),?_⟩
    exact (sub_le_self _ (mul_nonneg (zero_le_one.trans hψ) (by positivity))).trans (ht i hi).2
  have hshift' (k) (hk : k ∈ exposureLevels n) (j) (hj : j ∈ Finset.range (J+1)) :=
    (div_le_div_of_nonneg_right (hcmp j k) (Nat.cast_nonneg (α := ℝ) (planeIndices n).card)).trans
      (hshift k hk j hj)
  have hx := trip_slope_budget hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu'
    hN hJ hA hz hε hε' hg hsel hG hsmall hβ hβ' ht hd hk hsize hQ' hchoice hn hK hdepth hint
    hcontact hshift hfraction hinfo hregret hm d
  have hy := trip_slope_budget hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu'
    hN hJ hA hz hε hε' hg hsel hG hsmall hψ hψ' ht he hk hsize hQ' hchoice hn hK hdepth hint'
    hcontact hshift' hfraction hinfo hregret' hm d
  have h0 := trip_slope_budget hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu'
    hN hJ hA hz hε hε' hg hsel hG hsmall hβ hβ' ht hd hk hsize hQ' hchoice hn hK hdepth hint
    hcontact hshift hfraction hinfo hregret hm 0
  have hr := trip_variation_budget (u := u) hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel
    hdepth hβ hβ' hsmall hm hd' hK
  have hi := trip_information_budget hμ hU hf hσ.continuous ha hb hsel zero_lt_one le_rfl
    hdepth hK hinfo (m+d)
  rw [Nat.cast_add] at hi
  have hh := Finset.sum_le_sum (s := planeIndices n) fun i hi =>
    Finset.sum_le_sum (s := exposureLevels n) fun k h =>
    Finset.sum_le_sum (s := Finset.range (J+1)) fun j hj =>
      tripRemainder_heat (u := u) hμ hU hl hf hσ hD ha hb hc hW hε hε' (ht i hi) hg
        hsel hQ hδ hδ' (hsmall k h j hj) hψ hψβ hβ' hm hd' hs
  simp only [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.sum_div] at hh
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact heatBudget_bound (arrayVolume_nonneg n) hE hchoice.2.2.2.1 hchoice.1 hs.1 hh hx hy h0 hr hi

end FPP3
