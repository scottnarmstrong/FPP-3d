module

public import FPP3.Prism.FreshPower
public import FPP3.Prism.ColumnHeat
public import FPP3.Prism.EntryError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summed second and fourth moments from the heat bound
-/

@[expose] public section

open IsotropicVariance MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : ℕ}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ}
variable {n Q X : ℝ} {Y : ℕ × ℕ × ℕ → Ω → (ι → ℝ) → ℝ} {C : ι → Pt 2}
    [IsProbabilityMeasure P]

noncomputable def freshSquareCost (R X : ℝ) : ℝ :=
  3*((π/2)^2*(1073741824 * R)) + 4*X^2

noncomputable def freshFourthCost (L R X : ℝ) : ℝ :=
  (5*(π/2)^2*L + X^2) * freshSquareCost R X

theorem freshSquareCost_nonneg (hR : 0 ≤ R) (X : ℝ) : 0 ≤ freshSquareCost R X := by
  unfold freshSquareCost
  positivity

theorem freshFourthCost_nonneg (hL : 0 ≤ L) (hR : 0 ≤ R) (X : ℝ) : 0 ≤ freshFourthCost L R X := by
  unfold freshFourthCost freshSquareCost
  positivity

theorem column_power (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hQ : 0 < Q) (hS : rowSize n J ≤ Q)
    (hm : ∀ x ∈ arrayEntries n J, Measurable (Function.uncurry (Y x)))
    (hL : 0 ≤ L) (hf : ∀ x ∈ arrayEntries n J, ∀ w, EuclideanLipSq L (Y x w))
    (hh : ∀ x ∈ arrayEntries n J, ∀ w, (∫ y, Y x w y ∂normalVector ι)^2 ≤
      (X * (rowSize n x.2.2 / Q))^2)
    (hc : ColumnHeat P C n J R Y) :
    (∑ x ∈ arrayEntries n J, freshPower P (Y x) 2) ≤ arrayVolume n * freshSquareCost R X ∧
    (∑ x ∈ arrayEntries n J, freshPower P (Y x) 4) ≤ arrayVolume n * freshFourthCost L R X := by
  have hs : (∑ x ∈ arrayEntries n J, freshPower P (Y x) 2) ≤ arrayVolume n * freshSquareCost R X := by
    have hu := Finset.sum_le_sum (s := arrayEntries n J) fun x hx =>
      freshPower_second (P := P) (hm x hx) hL (hf x hx) (hh x hx)
    rw [Finset.sum_add_distrib] at hu
    have ht := hc.2.1 0
    rw [pow_zero,mul_one] at ht
    refine hu.trans ((add_le_add ht (entryMean_sum hn hK hQ hS X)).trans_eq ?_)
    unfold freshSquareCost
    ring
  refine ⟨hs,?_⟩
  have hh' (x) (hx : x ∈ arrayEntries n J) (w) :
      (∫ y, Y x w y ∂normalVector ι)^2 ≤ X^2 := by
    refine (hh x hx w).trans ?_
    rw [mul_pow]
    exact mul_le_of_le_one_right (sq_nonneg _)
      (pow_le_one₀ (entryRatio_nonneg hQ n x) (entryRatio_le hQ hS hx))
  have hu := Finset.sum_le_sum (s := arrayEntries n J) fun x hx =>
    freshPower_fourth (P := P) (hm x hx) hL (hf x hx) (hh' x hx)
  rw [← Finset.mul_sum] at hu
  refine hu.trans ((mul_le_mul_of_nonneg_left hs (by positivity)).trans_eq ?_)
  unfold freshFourthCost
  ring

end FPP3
