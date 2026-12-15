module

public import FPP3.Braids.HatSiteEstimate
public import FPP3.Braids.ResidualGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A lower bound for the signed site sum
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


noncomputable def siteSum (ν : ProbabilityMeasure RationalField) (N : ℕ)
    (ℓ : ℝ) (p e₀ : BraidSpace) (d₀ B r : ℝ)
    (P₀ P₁ : RationalField → RationalTrajectory) : ℝ :=
  ∑ j ∈ Finset.range N, ∑ k ∈ siteLabels r N,
    ∫ X, siteIntegral N (j+1) ℓ 0 p e₀ N d₀ B r (P₀ X) (P₁ X) X k
      ∂(ν : Measure RationalField)

theorem siteSum_lower (hν : InterpolatedLimit ν) (hw : Optimum ν ℓ 0 P₀)
    (hw' : Optimum ν ℓ p P₁) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (hl : ℓ ≤ N) (hr : 0 < r) (hd : r ≤ d₀)
    (hd' : d₀ ≤ 1) (hB : 0 ≤ B) (hB' : B ≤ 1) (ht : ‖p‖ ≤ t) (ht' : t ≤ N)
    (hm : ∀ j ≤ N, 0 < j → (ν : Measure RationalField).real
      {X | ¬ (WinnerWindow X N j ℓ 0 N d₀ B (P₀ X) ∧ WinnerWindow X N j ℓ p N d₀ B (P₁ X))}
        ≤ 1 / (N:ℝ)^16)
    (hh : ε < ∑ j ∈ Finset.range N, ∫ X, residualSlope N (j+1) ℓ p e₀ N d₀ B P₀ P₁ X
      ∂(ν : Measure RationalField)) :
    ε - residualMoment ν t / (N:ℝ)^2 < siteSum ν N ℓ p e₀ d₀ B r P₀ P₁ := by
  let V (j : ℕ) := ∫ X, residualSlope N (j+1) ℓ p e₀ N d₀ B P₀ P₁ X ∂(ν : Measure RationalField)
  let U (j : ℕ) := ∑ k ∈ siteLabels r N,
    ∫ X, siteIntegral N (j+1) ℓ 0 p e₀ N d₀ B r (P₀ X) (P₁ X) X k ∂(ν : Measure RationalField)
  have hc : ∑ j ∈ Finset.range N, (V j-U j) ≤ residualMoment ν t / (N:ℝ)^2 := by
    refine (Finset.sum_le_sum (g:=fun _ => residualMoment ν t / (N:ℝ)^3) ?_).trans_eq ?_
    · intro j hj
      have hn : j+1 ≤ N := Finset.mem_range.mp hj
      exact (abs_le.mp (hatSite_estimate hν hw hw' hℓ he hN hn (Nat.succ_pos j)
        hl hr hd hd' hB hB' ht ht' (hm _ hn (Nat.succ_pos j)))).2
    rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
    field_simp
  rw [Finset.sum_sub_distrib] at hc
  change ε < ∑ j ∈ Finset.range N, V j at hh
  change ε - _ < ∑ j ∈ Finset.range N, U j
  linarith only [hc,hh]

end FPP3
