module

public import FPP3.Prism.ArrayQuartic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single multiplier controls all terms of the selected array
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

theorem tripRegret_array (hμ : IsWhiteNoise id μ)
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
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η) :
    ∃ ρ ∈ Ioo (0:ℝ) 1, (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
      tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))/2 ≤
      (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
        (tripCorrelation μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ) 1 -
          tripCorrelation μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ) 0 +
          signedRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))) +
      (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
        ((3/2)*(meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j) +
          meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-(β*(rowRadius n j k : ℝ)))/2)) +
      (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
        driftCharge μ U l f σ u n Γ sel G (planeStart n+i) ρ β η θ j k) := by
  have hs (j k : ℕ) (hkj : W ≤ blockRadius n (youngLevel n) j k) :
      W ≤ (rowRadius n j k : ℝ) ∧ W ≤ (β*(rowRadius n j k : ℝ)) := by
    have hh : W ≤ (rowRadius n j k : ℝ) :=
      hkj.trans (div_le_self (by positivity) (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2)))
    exact ⟨hh,hh.trans (le_mul_of_one_le_left (by positivity) hβ)⟩
  refine array_absorb (C := fun i k j => tripCorrelation μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))
    (R := fun i k j => tripRate μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))
    (X := fun i k j => signedRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))
    (Y := fun i k j => ((3/2)*(meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j) +
          meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-(β*(rowRadius n j k : ℝ)))/2))
    (A := fun i k j => tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k : ℝ))
    (Z := fun i k j ρ => driftCharge μ U l f σ u n Γ sel G (planeStart n+i) ρ β η θ j k) ?_ ?_
  · intro i _ k hk' j hj'
    have hh := hs j k (hsmall k hk' j hj')
    exact tripCorrelation_regular hμ hf hσ ha hb hU hl (fun z => (hD z).1)
      hc hW hQ hδ hδ' (by linarith only [hh.1,hW])
      (mul_nonneg (zero_le_one.trans hβ) (by positivity))
      (mul_le_mul_of_nonneg_right hβ' (by positivity)) u n Γ sel i k
  intro τ hτ i hi k hk' j hj'
  exact tripRegret_rate hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ
    (hd i hi k hk' j hj') (hs j k (hsmall k hk' j hj')).2 hA hz hε hε'
    (ht i hi) hg hsel hG (hsmall k hk' j hj') hβ hβ' rfl hτ (hk k hk') (hsize j hj')
    (hQ' j hj') hchoice rfl

end FPP3
