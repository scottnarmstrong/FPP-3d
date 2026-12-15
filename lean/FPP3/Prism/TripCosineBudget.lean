module

public import FPP3.Prism.EntryNested
public import FPP3.Prism.TripPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The heat budget implies both nonlinear test budgets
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
variable {d' : CrossingRecord (recordExtent n) (recordExtent n)} {w : WhiteNoiseConfig (Pt 2)}


theorem trip_cosine_budget (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hsel : Measurable sel) (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (hS : rowSize n J ≤ Q)
    (hheat : ColumnHeat (μ.prod (normalVector (BoxGrid M))) (boxPoint l) n J R (columnRemainder U l f σ Q δ W c u n Γ sel ψ β))
    (hR : 0 ≤ R) (ht : 0 < τ) :
    ((∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M)))
      (recordProfile U l f σ u n Γ sel (entryCosineDifference U l f σ Q δ W c u n ψ β τ) x) 2) ≤ arrayVolume n * (cosineBudget τ ((π/2)^2*(16*stripEnergy f a b c D 1)) (freshSquareCost R ((π/2)^2 * stripEnergy f a b c D 4 / 2)) (5*((π/2)^2*(1073741824 * R))))) ∧
    ∀ m, (∑ x ∈ arrayEntries n J, meanProjectionTail (μ.prod (normalVector (BoxGrid M)))
      (recordProfile U l f σ u n Γ sel (entryCosineDifference U l f σ Q δ W c u n ψ β τ) x) (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m)
      (exposureVariance (m+1))) ≤ arrayVolume n * (cosineBudget τ ((π/2)^2*(16*stripEnergy f a b c D 1)) (freshSquareCost R ((π/2)^2 * stripEnergy f a b c D 4 / 2)) (5*((π/2)^2*(1073741824 * R)))) * ((15/16:ℝ)^m)^2 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let A := columnLinear U l f σ Q δ W c u n Γ sel ψ β
  let N := columnRemainder U l f σ Q δ W c u n Γ sel ψ β
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hL := remainderCost_nonneg he
  have hs := (trip_column_power hμ hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hk hsel hn hK hS hheat).1
  have hm (x) (_ : x ∈ arrayEntries n J) : Measurable (Function.uncurry (N x)) :=
    measurable_tripRemainder hU hl hf hσ.continuous ha hb hsel
  have hA (x) (hx : x ∈ arrayEntries n J) (z) :
      EuclideanLipSq ((π/2)^2*(16*stripEnergy f a b c D 1)) (A x z) :=
    blockLinear_lip (by positivity) (columnIncrement_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx z)
      (entryStrip (M := M) l n ψ β x)
  have hN (x) (hx : x ∈ arrayEntries n J) (z) :
      EuclideanLipSq (remainderCost (stripEnergy f a b c D 1)) (N x z) :=
    columnRemainder_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx z
  have hi (x) (hx : x ∈ arrayEntries n J) :
      Integrable (fun z => ∫ y, N x z y^2 ∂normalVector (BoxGrid M)) (μ.prod (normalVector (BoxGrid M))) :=
    integrable_fresh_second (hm x hx) hL (hN x hx)
      (columnRemainder_mean hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hk hx)
  have hd (x) (_ : x ∈ arrayEntries n J) (z) (m) : DependsOn (A x z)
      (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m) :=
    blockLinear_depends (J := entryStrip (M := M) l n ψ β x)
      (fun _ hi => entryStrip_subset hψ hβ' m hi) _
  have hv (m) : (∑ x ∈ arrayEntries n J, meanProjectionTail (μ.prod (normalVector (BoxGrid M))) (N x)
      (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m) (exposureVariance (m+1))) ≤
      arrayVolume n * (5*((π/2)^2*(1073741824 * R))) * ((15/16:ℝ)^m)^2 := by
    unfold entrySchedule windowSchedule
    rw [zero_add]
    exact (hheat.2.2.2 m).trans_eq (by ring)
  exact cosineDifference_budget (J := entrySchedule (boxPoint l : BoxGrid M → Pt 2) n)
    ht (by positivity) hA hL hN hi hm hd (arrayVolume_nonneg n)
    (freshSquareCost_nonneg hR _) (by positivity) hs hv

end FPP3
