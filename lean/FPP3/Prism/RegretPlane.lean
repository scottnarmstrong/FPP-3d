module

public import FPP3.Prism.RegretColumns
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging the nearby and shifted planes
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

theorem sum_shifted_cost (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (k : ℕ) (d j : ℕ) {z : ℝ} (hz : 0 ≤ z)
    (hn : 100 ≤ n)
    (hc : meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j ≤ z)
    (hd : (d:ℝ)/((planeIndices n).card:ℝ) ≤ z)
    (hf' : (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i))/((planeIndices n).card:ℝ) ≤ z) :
    (𝔼 i ∈ planeIndices n, ((3/2)*(meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j) +
          meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-d)/2)) ≤ 3*z := by
  have hh := div_le_div_of_nonneg_right (meanFractionSq_shift μ hf hσ ha hb hsel U l Q hδ hδ' W c u n Γ k d)
    (Nat.cast_nonneg (α := ℝ) (planeIndices n).card)
  rw [add_div] at hh
  rw [Finset.expect_add_distrib,Finset.expect_const (planeIndices_nonempty hn),
    Finset.expect_eq_sum_div_card,← Finset.sum_div,div_right_comm]
  linarith only [hh,hc,hf',hd,hz]

theorem sum_boundary_cost (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hr : W ≤ 4*(rowRadius n j k : ℝ)) (hh' : (d:ℝ) ≤ 4*(rowRadius n j k : ℝ))
    (hn : 100 ≤ n) (u : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel)
    (hk : firstDepthIndex n ≤ k) :
    (𝔼 i ∈ planeIndices n, (tripCorrelation μ U l f σ Q δ W c u n Γ sel i k d (rowRadius n j k : ℝ) 1 -
          tripCorrelation μ U l f σ Q δ W c u n Γ sel i k d (rowRadius n j k : ℝ) 0 +
          signedRegret μ U l f σ Q δ W c u n Γ sel i k d (rowRadius n j k : ℝ))) ≤
      ((d:ℝ)*priceRange Q δ/((planeIndices n).card:ℝ))/rowSize n j := by
  rw [← rowSize_eq hk]
  exact tripCorrelation_plane hμ hf hσ ha hb hU hl hD hc hW hQ hδ hδ' hr hh' hn u Γ hsel k

end FPP3
