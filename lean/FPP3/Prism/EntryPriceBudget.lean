module

public import FPP3.Prism.EntryPriceCost
public import FPP3.Prism.TripHeatSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the price coefficient errors over the original array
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
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}

theorem entryRadius_lower (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (x : ℕ × ℕ × ℕ) (hx : x ∈ arrayEntries n J) : W ≤ entryRadius n x := by
  obtain ⟨_,hk,hj⟩ := mem_arrayEntries.mp hx
  refine (hsmall _ hk _ hj).trans ?_
  exact div_le_self (entryRadius_pos n x).le (one_le_pow₀ (by norm_num))

theorem entryPrice_budget (hμ : IsWhiteNoise id μ)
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
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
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
    (hregret : (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k))) ≤ 1) :
    (∑ x ∈ arrayEntries n J, entryMarkChange μ U l f σ u n Γ sel (entryPriceSlope U l f σ Q δ W c u n ψ β)
      (heldSlope (n := n) (entryPrefixMark μ U l f σ u n Γ sel G ψ β)) x) ≤ arrayVolume n * slopeBudget η θ := by
  have hh (x) (hx : x ∈ arrayEntries n J) :=
    entryPrice_cost (u := u) hμ hU hl hf hσ hD ha hb hc hW hε hε' (ht _ (mem_arrayEntries.mp hx).1) hg (entryRadius_lower hsmall x hx) hQ hδ hδ' hψ hβ hβ'
  refine (Finset.sum_le_sum hh).trans ?_
  rw [sum_arrayEntries]
  have he := trip_slope_budget hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hA hz hε hε' hg hsel hG hsmall (hψ.trans hβ) hβ' ht hd hk hsize hQ' hchoice hn hK hdepth hint hcontact hshift hfraction hinfo hregret
    (Nat.zero_le _) 0
  have hp : exposureVariance 0 = 1 := by simp [exposureVariance]
  simp only [hp,mul_one,sqrt_one,one_mul,Nat.cast_zero,zero_add,one_pow] at he
  exact he

end FPP3
