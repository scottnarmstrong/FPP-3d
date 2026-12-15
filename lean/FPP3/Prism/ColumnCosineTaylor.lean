module

public import FPP3.Prism.MeanCosineTaylor
public import FPP3.Prism.TripMixedTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An entrywise signed Taylor bound in the continuum model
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


theorem column_cosine_taylor (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4) (hx : x ∈ arrayEntries n J) :
    |freshPower (μ.prod (normalVector (BoxGrid M))) (columnIncrement U l f σ Q δ W c u n Γ sel ψ β x) 2 -
      meanCosine (μ.prod (normalVector (BoxGrid M))) (columnIncrement U l f σ Q δ W c u n Γ sel ψ β x) τ -
      (∫ w, gaussianCorrection τ (columnEnergy U l f σ Q δ W c u n Γ sel ψ β x w) ∂(μ.prod (normalVector (BoxGrid M)))) -
      meanLossPair (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) (columnCoefficient U l f σ Q δ W c u n Γ sel ψ β x) τ| ≤
      4*meanLinearTail (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) (columnCoefficient U l f σ Q δ W c u n Γ sel ψ β x) τ +
      (2/τ^2)*freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) 4 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hz (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : (∑ i, columnCoefficient U l f σ Q δ W c u n Γ sel ψ β x z i^2) ≤ ((π/2)^2*(16*stripEnergy f a b c D 1)) := by
    rw [columnCoefficient_sq]
    exact columnEnergy_bound hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx z
  have hh := mean_cosine_taylor (P := (μ.prod (normalVector (BoxGrid M)))) (Y := columnIncrement U l f σ Q δ W c u n Γ sel ψ β x)
    (H := columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) hτ
    (measurable_columnIncrement hU hl hf hσ.continuous ha hb hsel)
    (by positivity) (columnIncrement_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx)
    (measurable_tripRemainder hU hl hf hσ.continuous ha hb hsel)
    (measurable_columnCoefficient hU hl hf hσ.continuous ha hb hsel)
    hz (remainderCost_nonneg he) (columnRemainder_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx)
    (columnRemainder_mean hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hk hx) columnIncrement_split
  simpa only [columnCoefficient_sq] using hh

end FPP3
