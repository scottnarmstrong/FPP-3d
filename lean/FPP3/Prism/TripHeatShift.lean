module

public import FPP3.Prism.TripHeatCharges
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The shifted crossing fraction and contact budget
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

theorem trip_shift_budget (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hδ : 0 < δ) (hδ' : δ ≤ 1) (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hdepth : J ≤ scaleCount n)
    (hint : ∃ d : ℕ, β = d)
    (hcontact : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j ≤ (1/((scaleCount n):ℝ)^2))
    (hshift : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (β*(rowRadius n j k : ℝ))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hfraction : ∀ k ∈ exposureLevels n, (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2)) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), (meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j + meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-(β*(rowRadius n j k : ℝ))))) ≤ arrayVolume n * 6 := by
  obtain ⟨v,hv⟩ := hint
  have he (k : ℕ) (hk : k ∈ exposureLevels n) (j : ℕ) (hj : j ∈ Finset.range (J+1)) :
      (𝔼 i ∈ planeIndices n, (meanContact μ f b c W ε u D H L Q δ G A k/rowSize n j + meanFractionSq μ U l f σ Q δ W c u n Γ sel k ((planeStart n+i)-(β*(rowRadius n j k : ℝ))))) ≤
        3*(1/((scaleCount n):ℝ)^2) := by
    have hh := div_le_div_of_nonneg_right
      (meanFractionSq_shift μ hf hσ ha hb hsel U l Q hδ hδ' W c u n Γ k (v*rowRadius n j k))
      (Nat.cast_nonneg (α := ℝ) (planeIndices n).card)
    rw [add_div] at hh
    simp only [Nat.cast_mul,← hv] at hh
    rw [Finset.expect_add_distrib,Finset.expect_const (planeIndices_nonempty hn),
      Finset.expect_eq_sum_div_card]
    linarith only [hcontact k hk j hj,hshift k hk j hj,hfraction k hk,hh]
  exact (sum_plane_bounds he hn hK).trans
    (mul_le_mul_of_nonneg_left (heatBudget_scales hK hdepth).1 (arrayVolume_nonneg n))

theorem trip_regret_budget (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (hregret : (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k))) ≤ 1) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), tripRegret μ U l f σ Q δ W c u n Γ sel i k (β*(rowRadius n j k : ℝ)) (rowRadius n j k)) ≤ arrayVolume n := by
  rw [sum_rowAverage_eq hn hK]
  exact mul_le_of_le_one_right (arrayVolume_nonneg n) hregret

end FPP3
