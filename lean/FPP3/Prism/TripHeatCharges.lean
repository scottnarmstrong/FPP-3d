module

public import FPP3.Prism.HeatBudgetSum
public import FPP3.Prism.WeightedSlope
public import FPP3.Prism.TripRemainderLaws
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Information and mark variation in array units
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

theorem trip_information_budget (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n) (hK : 20 ≤ scaleCount n)
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤ (planeIndices n).card*((scaleCount n):ℝ)) (m : ℕ) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixInformation μ U l f σ u n Γ sel (planeStart n+i) ρ m j k) ≤
      arrayVolume n * (44800000*((m:ℝ)+1)^2) := by
  have hh := Finset.sum_le_sum (s := planeIndices n) fun i _ =>
    prefixInformation_sum (t := (planeStart n+i)) (Γ := Γ) (u := u) hμ hU hf hσ ha hb hsel hρ hρ'
      hJ hK m
  rw [← Finset.mul_sum] at hh
  have he := (heatBudget_scales hK hJ).2.1
  have hi := hinfo.trans (mul_le_mul_of_nonneg_left he
    (Nat.cast_nonneg (α := ℝ) (planeIndices n).card))
  refine hh.trans ((mul_le_mul_of_nonneg_left hi (by positivity)).trans_eq ?_)
  unfold arrayVolume
  ring

theorem trip_variation_budget (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : ∀ i ∈ planeIndices n, (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hJ : J ≤ scaleCount n)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hW' : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hd : 0 < d) (hK : 20 ≤ scaleCount n) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixVariation μ U l f σ u n Γ sel G (planeStart n+i) β m j k d) ≤
      arrayVolume n * ((d:ℝ) * (320 * stripEnergy f a b c D 1)) := by
  have hh := Finset.sum_le_sum (s := planeIndices n) fun i hi =>
    prefixVariation_sum (u := u) hμ hU hl hf hσ hD ha hb hc hW hε hε' (ht i hi) hg
      hsel hJ hβ hβ' hW' hm hd
  rw [Finset.sum_const,nsmul_eq_mul] at hh
  have he := (heatBudget_scales hK hJ).2.2
  have hx := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  refine hh.trans ((mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right he
    (by positivity)) (by positivity)).trans_eq ?_)
  unfold arrayVolume
  ring

end FPP3
