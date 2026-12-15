module

public import FPP3.Prism.EntryPriceBudget
public import FPP3.Prism.RecordTestSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First cosine comparison on the original observations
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
variable {K : ℝ}

theorem entryPrice_compare (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : ∀ i ∈ planeIndices n, (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hJ : J ≤ scaleCount n) (hK : 20 ≤ scaleCount n)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hk' : 4*stripEnergy f a b c D 1 ≤ K) (hp' : ((π/2)^2*(16*stripEnergy f a b c D 1)) ≤ K) (hτ : 0 < τ) (hZ : 0 < Z)
    (hs : (π/2)^2 * ((44800000*Z) * (24*(16*τ^2*K))) ≤ 1 / 12)
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card*(((scaleCount n):ℝ)*Z))
    (he : (∑ x ∈ arrayEntries n J, entryMarkChange μ U l f σ u n Γ sel (entryPriceSlope U l f σ Q δ W c u n ψ β)
      (heldSlope (n := n) (entryPrefixMark μ U l f σ u n Γ sel G ψ β)) x) ≤ arrayVolume n * E) :
    (∑ x ∈ arrayEntries n J, |entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPriceSlope U l f σ Q δ W c u n ψ β) x -
      entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPrefixMark μ U l f σ u n Γ sel G ψ β) x|) ≤
      arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*E)*√(44800000*Z)) := by
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hk : 0 ≤ K := (by positivity : 0 ≤ 4*stripEnergy f a b c D 1).trans hk'
  have hg' (x) (hx : x ∈ arrayEntries n J)
      (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
      (∑ i, entryPrefixMark μ U l f σ u n Γ sel G ψ β x d' w i^2) ≤ K :=
    (entryPrefixMark_sq hU hl hf hσ hD ha hb hc hW hε hε'
      (ht _ (mem_arrayEntries.mp hx).1) hg (entryRadius_lower hsmall x hx) hβ' _ _).trans hk'
  have hh := entrySlopeGap_held_sum (g₁ := entryPriceSlope U l f σ Q δ W c u n ψ β)
    (g₃ := entryPrefixMark μ U l f σ u n Γ sel G ψ β) (X := arrayEntries n J)
    hμ hU hl hf hσ.continuous ha hb hsel hτ zero_lt_one le_rfl
    (fun _ _ => regional_entryPriceSlope hU hl hf hσ.continuous ha hb)
    (fun _ _ => regional_entryPrefixMark hU hl)
    hk (fun _ hx d w => (entryPriceSlope_sq hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx d w).trans hp')
    hg' (fun _ _ => entryPriceSlope_support hψ hβ') (fun _ _ => entryPrefixMark_support hψ hβ')
    (by positivity) hs
    (prefix_information_rate hμ hU hf hσ.continuous ha hb hsel hJ hK hZ.le hinfo) he
  rwa [sqrt_one,mul_one] at hh

end FPP3
