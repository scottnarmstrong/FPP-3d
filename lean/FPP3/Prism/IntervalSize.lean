module

public import FPP3.Prism.IntervalRate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform scale conditions for every physical subinterval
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

theorem interval_size (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c)
    (hk : firstDepthIndex n ≤ k)
    (hsize : √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : rowSize n j ≤ Q)
    (hτ : τ ∈ Ioo (0:ℝ) 1) (m : ℕ) :
    √(stripEnergy f a b c D (4*blockRadius n m j k)) * √(exposureVariance k) ≤ Q/4 ∧
      √(blockRadius n m j k*(τ^4*exposureVariance k)) ≤ Q := by
  have he := stripEnergy_nonneg f D ha hb hc (by norm_num : (0:ℝ) ≤ 1)
  have hr := blockRadius_pos n m j k
  have hp := (exposureVariance_bounds k).1
  have hh : blockRadius n m j k ≤ (rowRadius n j k : ℝ) :=
    div_le_self (by positivity) (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2))
  rw [← rowSize_eq hk] at hsize hQ'
  rw [stripEnergy_four,sqrt_mul (by positivity : 0 ≤ 4*stripEnergy f a b c D 1),
    mul_assoc,← sqrt_mul hr.le]
  obtain ⟨_,_,hs,hsp,_⟩ := quartic_exposure hτ k
  constructor
  · rw [mul_comm (blockRadius n m j k)]
    exact le_trans (mul_le_mul_of_nonneg_left (sqrt_le_sqrt (mul_le_mul_of_nonneg_left hh hp.le))
      (sqrt_nonneg _)) hsize
  rw [mul_comm (blockRadius n m j k)]
  exact (sqrt_le_sqrt (mul_le_mul hsp hh hr.le hp.le)).trans hQ'

theorem age_charge_sum {L X : ℝ} {a b : ℕ → ℝ} (N : ℕ) (hX : 0 ≤ X)
    (h : ∀ m < N, a m ≤ ageWeight m*(X/16+b m))
    (he : L = ∑ m ∈ Finset.range N, a m) :
    L ≤ X/2 + ∑ m ∈ Finset.range N, ageWeight m*b m := by
  rw [he]
  refine le_trans (Finset.sum_le_sum fun m hm => h m (Finset.mem_range.mp hm)) ?_
  simp only [mul_add,Finset.sum_add_distrib,← Finset.sum_mul]
  linarith only [mul_le_mul_of_nonneg_right (ageWeight_sum N) hX]

end FPP3
