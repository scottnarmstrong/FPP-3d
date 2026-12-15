module

public import FPP3.Prism.RegretPlane
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite estimate for a column of absolute regrets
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
variable {i d : ℕ} {B : ℝ}
open Finset
open scoped BigOperators

theorem tripRegret_bound (hμ : IsWhiteNoise id μ)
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
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η) {z Z : ℝ} (hz' : 0 ≤ z)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hdepth : J ≤ scaleCount n)
    (hint : ∃ d : ℕ, β = d)
    (hcontact : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j ≤ z)
    (hshift : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (β*(rowRadius n j k : ℝ))/((planeIndices n).card:ℝ) ≤ z)
    (hboundary : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1),
      ((β*(rowRadius n j k : ℝ))*priceRange Q δ/((planeIndices n).card:ℝ))/rowSize n j ≤ z)
    (hfraction : ∀ k ∈ exposureLevels n, (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i))/((planeIndices n).card:ℝ) ≤ z)
    (hZ : 0 ≤ Z) (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤ (planeIndices n).card*Z) :
    (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k =>
      tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))) ≤
      8*((J:ℝ)+1)*z + 2*(960 * driftBudget (stripEnergy f a b c D 1) η θ (scaleCount n) Z)/((exposureLevels n).card:ℝ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨ρ,hρ,hh⟩ := tripRegret_array hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hA hz hε hε' hg hsel hG hsmall hβ hβ' ht hd hk hsize hQ' hchoice
  have he (j k : ℕ) : ∃ d : ℕ, (β*(rowRadius n j k : ℝ)) = d := by
    obtain ⟨b,hb⟩ := hint
    exact ⟨b*rowRadius n j k,by rw [hb,Nat.cast_mul]⟩
  have hd' := driftCharge_trip hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel hρ.1 hρ.2.le
    hdepth hβ hβ' hsmall hK hchoice.2.2.2.1 hchoice.1 hZ hinfo
  refine sum_rowAverage_bound (F := fun i k j => tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))
    (X := fun i k j => (tripCorrelation μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ) 1 -
          tripCorrelation μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ) 0 +
          signedRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ)))
    (Y := fun i k j => ((3/2)*(meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j) +
          meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-(β*(rowRadius n j k : ℝ)))/2))
    (Z := fun i k j => driftCharge μ U l f σ u n Γ sel G (planeStart n+i) ρ β η θ j k) hn hK hh ?_ ?_ hd'
  · intro k hk' j hj'
    obtain ⟨d,hd⟩ := he j k
    have hu : W ≤ (rowRadius n j k : ℝ) :=
      (hsmall k hk' j hj').trans
        (div_le_self (by positivity) (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2)))
    have hr : W ≤ 4*(rowRadius n j k : ℝ) := by linarith only [hu,hW]
    have hd' : (d:ℝ) ≤ 4*(rowRadius n j k : ℝ) := hd ▸ mul_le_mul_of_nonneg_right hβ' (by positivity)
    have h := hboundary k hk' j hj'
    simp only [hd] at h ⊢
    exact (sum_boundary_cost hμ hf hσ ha hb hU hl (fun z => (hD z).1) hc hW hQ hδ hδ'
      hr hd' hn u Γ hsel (hk k hk')).trans h
  intro k hk' j hj'
  obtain ⟨d,hd⟩ := he j k
  have h := hshift k hk' j hj'
  simp only [hd] at h ⊢
  exact sum_shifted_cost μ hf hσ.continuous ha hb hsel U l Q hδ hδ' W c u n Γ k d j
    hz' hn (hcontact k hk' j hj') h (hfraction k hk')

end FPP3
