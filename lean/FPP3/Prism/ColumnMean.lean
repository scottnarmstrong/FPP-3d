module

public import FPP3.Prism.EntryError
public import FPP3.Prism.RemainderMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The pointwise mean bound in a column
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

theorem columnRemainder_mean (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hx : x ∈ arrayEntries n J)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    (∫ y, columnRemainder U l f σ Q δ W c u n Γ sel ψ β x z y ∂normalVector (BoxGrid M))^2 ≤
      (((π/2)^2 * stripEnergy f a b c D 4 / 2) * (rowSize n x.2.2 / Q))^2 := by
  obtain ⟨_,hk',hj⟩ := mem_arrayEntries.mp hx
  have hr := (entryRadius_pos n x).le
  have hv := mul_nonneg (zero_le_one.trans hψ) hr
  have hh := profileRemainder_mean (t := entryPlane n x)
    hf hσ ha hb (cellFamily_orthogonal hU) (cellFamily_support_one hU hl)
    (fun z => (hD z).1) hc hW hQ hδ hδ' (exposureVariance_bounds x.2.1).1
    ((hsmall _ hk' _ hj).trans (blockRadius_le n (youngLevel n) _ _)) hv
    (mul_le_mul_of_nonneg_right hβ hr) (mul_le_mul_of_nonneg_right hβ' hr) u
    (recordAt f σ n u Γ sel (entryPlane n x) z.1)
    (bridgeNoise U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1) z.1 z.2)
  rw [rowSize_eq (hk _ hk')] at hh
  exact pow_le_pow_left₀ hh.1 hh.2 2

end FPP3
