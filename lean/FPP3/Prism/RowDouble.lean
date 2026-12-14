module

public import FPP3.Prism.TripFresh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Adjacent-strip and linear comparisons after averaging
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

theorem rowAverage_linear (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    {F G : ℕ → ℕ → ℝ} {a b : ℝ}
    (h : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, a * F i k ≤ G i k + b) :
    a * rowAverage n F ≤ rowAverage n G + b := by
  have hh : rowAverage n (fun i k => a * F i k) ≤ rowAverage n (fun i k => G i k + b) :=
    rowAverage_mono h
  rw [rowAverage_mul,rowAverage_add,rowAverage_const hn hK] at hh
  exact hh

theorem rowAverage_double (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    {F G H : ℕ → ℕ → ℝ} {b : ℝ}
    (h : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, (F i k + G i k)/2 - b ≤ H i k) :
    (rowAverage n F + rowAverage n G)/2 - b ≤ rowAverage n H := by
  have hh : (1/2) * rowAverage n (fun i k => F i k + G i k) ≤ rowAverage n H + b := by
    refine rowAverage_linear hn hK fun i hi k hk => ?_
    linarith only [h i hi k hk]
  rw [rowAverage_add] at hh
  linarith

theorem freshRow_double [IsProbabilityMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hsel : Measurable sel)
    (u : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) {r : ℕ → ℝ} {S : ℝ}
    (hr : ∀ k ∈ exposureLevels n, W ≤ 4*r k)
    (he : ∀ k ∈ exposureLevels n, √(exposureVariance k*r k) = S) (hS : S ≤ Q) :
    (freshRow μ (fun x => x^2) U s f σ Q δ W c u n Γ sel (fun k => 2*r k) r +
      freshRow μ (fun x => x^2) U s f σ Q δ W c u n Γ sel (fun k => 3*r k) r) / 2 -
      adjacentCost (stripEnergy f a b c D 4) * (S/Q) ≤
      freshRow μ (fun x => x^2) U s f σ Q δ W c u n Γ sel (fun k => 2*r k) (fun k => 2*r k) := by
  apply rowAverage_double hn hK
  intro i _ k hk
  rw [← he k hk]
  exact tripFresh_double hf hσ ha hb hU hs hD hc hW hQ hδ hδ' hsel u n Γ i k
    (hr k hk) ((he k hk).trans_le hS)

end FPP3
