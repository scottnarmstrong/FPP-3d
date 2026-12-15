module

public import FPP3.Prism.EntryPriceCompare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price coefficient cosine over all rows
-/

@[expose] public section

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

noncomputable def leadingSize (E : ℝ) : ℝ := 4*E + (π/2)^2*(16*E)

noncomputable def leadingBudget (E τ η θ : ℝ) : ℝ :=
  let K := leadingSize E
  let C := 16*(π/2)^2*(τ^2+K)
  (1 + 34*C*slopeBudget η θ) +
    (128*(1 + 34*C*K) + 8*(1 + 34*C*(320*E)))

theorem trip_leading_cosine (hμ : IsWhiteNoise id μ)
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
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hsize : ∀ j ∈ Finset.range (J+1), √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : ∀ j ∈ Finset.range (J+1), rowSize n j ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hdepth : J + youngLevel n ≤ scaleCount n)
    (hint : ∃ d : ℕ, β = d)
    (hcontact : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j ≤ (1/((scaleCount n):ℝ)^2))
    (hshift : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (β*(rowRadius n j k : ℝ))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hfraction : ∀ k ∈ exposureLevels n, (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hregret : (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k))) ≤ 1)
    (hZ' : Z ≤ 1) (hτ : 0 < τ) (hZ : 0 < Z)
    (hs : (π/2)^2 * ((44800000*Z) * (24*(16*τ^2*(leadingSize (stripEnergy f a b c D 1))))) ≤ 1 / 12)
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card*(((scaleCount n):ℝ)*Z)) :
    (∑ x ∈ arrayEntries n J, |entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPriceSlope U l f σ Q δ W c u n ψ β) x|) ≤
      arrayVolume n * leadingBudget (stripEnergy f a b c D 1) τ η θ * √(44800000*Z) := by
  have hj : J ≤ scaleCount n := by omega
  have hk₀ (k) (hh : k ∈ exposureLevels n) : firstDepthIndex n ≤ k :=
    (Nat.le_add_right _ _).trans (hk k hh)
  have hi := hinfo.trans (mul_le_mul_of_nonneg_left
    (mul_le_of_le_one_right (Nat.cast_nonneg _) hZ') (Nat.cast_nonneg _))
  have he := entryPrice_budget hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hA hz hε hε' hg hsel hG hsmall hψ hβ hβ' ht hd hk₀ hsize hQ' hchoice hn hK hj hint hcontact hshift hfraction hi hregret
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hk' : 4*stripEnergy f a b c D 1 ≤ leadingSize (stripEnergy f a b c D 1) :=
    le_add_of_nonneg_right (by positivity)
  have hp' : ((π/2)^2*(16*stripEnergy f a b c D 1)) ≤ leadingSize (stripEnergy f a b c D 1) :=
    le_add_of_nonneg_left (by positivity)
  have hx := entryPrice_compare hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel hψ hβ hβ' hj hK hQ hδ hδ' hsmall hk' hp' hτ hZ hs hinfo he
  have hy := prefixMark_cosine hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel hψ hβ hβ' hdepth hK hk (entryRadius_lower hsmall) hk' hτ hZ hs hinfo
  refine le_trans ?_ ((add_le_add hx hy).trans_eq ?_)
  · rw [← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun x _ => ?_
    simpa only [sub_zero] using abs_sub_le (entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPriceSlope U l f σ Q δ W c u n ψ β) x) (entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPrefixMark μ U l f σ u n Γ sel G ψ β) x) 0
  unfold leadingBudget
  dsimp only
  ring

end FPP3
