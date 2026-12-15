module

public import FPP3.Prism.PrefixMarkCosine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First Gaussian coefficient of a price increment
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

noncomputable def entryPriceSlope (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (ψ β : ℝ) (x : ℕ × ℕ × ℕ)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) : BoxGrid M → ℝ :=
  blockCoefficient (entryStrip (M := M) l n ψ β x)
    (entryIncrement U l f σ Q δ W c u n ψ β x d' w)

theorem regional_entryPriceSlope (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) :
    Measurable[crossingInfo 1 (entryPlane n x) 12] (entryPriceSlope U l f σ Q δ W c u n ψ β x d') := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 (entryPlane n x) 12
  exact measurable_blockCoefficient (regional_profileIncrement hf hσ ha hb
    (cellFamily_support_one hU hl) _ _ _ _ Q δ W c u (entryPlane n x) d') _

theorem entryPriceSlope_support (hψ : 1 ≤ ψ) (hβ' : β ≤ 4)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) (m : ℕ)
    (i : BoxGrid M) (hi : i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m) :
    entryPriceSlope U l f σ Q δ W c u n ψ β x d' w i = 0 :=
  blockCoefficient_out (fun he => hi (entryStrip_subset hψ hβ' m he)) _

theorem entryPriceSlope_sq (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
    (∑ i, entryPriceSlope U l f σ Q δ W c u n ψ β x d' w i^2) ≤ ((π/2)^2*(16*stripEnergy f a b c D 1)) := by
  unfold entryPriceSlope
  rw [blockCoefficient_sq]
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact blockEnergy_le (by positivity)
    (entryIncrement_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx d' w) _

end FPP3
