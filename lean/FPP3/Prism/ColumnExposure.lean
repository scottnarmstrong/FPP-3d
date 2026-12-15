module

public import FPP3.Prism.ArrayEntries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the exposure variance over a column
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

theorem arrayEntries_exposure (hJ : J ≤ scaleCount n) :
    (∑ x ∈ arrayEntries n J, 2 * exposureVariance x.2.1) ≤ arrayVolume n * 14 := by
  rw [sum_arrayEntries]
  calc
    _ ≤ ∑ _i ∈ planeIndices n, ∑ _k ∈ exposureLevels n, (14 : ℝ) := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun k hk => ?_
      have hk' := (mem_exposureLevels.mp hk).1
      have ha : J + 1 ≤ 7 * (k + 1) := by omega
      have hb : J + 1 ≤ 7 * 2^k :=
        ha.trans (Nat.mul_le_mul_left 7 (Nat.lt_two_pow_self (n := k)))
      have hc : ((J+1 : ℕ):ℝ) ≤ 7*2^k := by exact_mod_cast hb
      change (∑ _j ∈ Finset.range (J+1), 2 * exposureVariance k) ≤ 14
      rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul,exposureVariance]
      field_simp
      linarith only [hc]
    _ = _ := by
      simp only [Finset.sum_const,nsmul_eq_mul,arrayVolume]
      ring

end FPP3
