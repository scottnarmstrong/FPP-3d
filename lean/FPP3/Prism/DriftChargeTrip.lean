module

public import FPP3.Prism.DriftBudgetSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A bound uniform in the variance multiplier and the depth of the array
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

theorem driftCharge_trip (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : ∀ i ∈ planeIndices n, (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hW' : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hK : 20 ≤ scaleCount n) (hη : 0 < η) (hθ : 0 < θ)
    (hL : 0 ≤ L) (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤ (planeIndices n).card*L) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
      driftCharge μ U l f σ u n Γ sel G (planeStart n+i) ρ β η θ j k) ≤
      (planeIndices n).card * (960 * driftBudget (stripEnergy f a b c D 1) η θ (scaleCount n) L) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 1)
  have hi (i : ℕ) (_ : i ∈ planeIndices n) : 0 ≤ tripInformation μ f σ n u Γ sel i :=
    recordInformation_nonneg (crossingInfo_le 1 (planeStart n+i) 12)
      (recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _)
  have he := driftBudget_sum (Nat.cast_nonneg (scaleCount n)) hL hE hi hinfo hη hθ
  rw [mul_left_comm]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left he (by norm_num : (0:ℝ) ≤ 960))
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi' =>
    driftCharge_plane hμ hU hl hf hσ hD ha hb hc hW hε hε' (ht i hi') hg hsel hρ hρ' hJ hβ hβ' hW' hK hη hθ

end FPP3
