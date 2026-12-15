module

public import FPP3.Prism.ColumnLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing a one-sided correction through the terminal row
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
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}
variable {F F' : ℝ → ℕ × ℕ × ℕ → ℝ}

theorem sum_column_step
    {G : ℕ × ℕ × ℕ → ℝ} (h : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n,
      G (i,k,0) ≤ G (i,k,J) + B) :
    (∑ x ∈ strictEntries n J, G x) ≤
      (∑ x ∈ strictEntries n J, G (nextRowEntry x)) + arrayVolume n * B := by
  have hh (i) (hi : i ∈ planeIndices n) (k) (hk : k ∈ exposureLevels n) :
      -B ≤ G (i,k,J) - G (i,k,0) := by linarith only [h i hi k hk]
  have he := Finset.sum_le_sum (s := planeIndices n) fun i hi =>
    Finset.sum_le_sum (s := exposureLevels n) (hh i hi)
  rw [← sum_nextRowEntry n J G,Finset.sum_sub_distrib] at he
  simp only [Finset.sum_const,nsmul_eq_mul] at he
  unfold arrayVolume
  linarith only [he]

theorem signedColumn_step (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    {e : ℕ → ℝ}
    (h₀ : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, F 1 (i,k,0) ≤ F 1 (i,k,J) + B)
    (hs : ∀ x ∈ strictEntries n J, F 1 (nextRowEntry x) ≤
      (F 2 x + F 3 x)/2 + e x.2.2) :
    signedColumn n J F ≤ arrayVolume n * (B + ∑ j ∈ Finset.range J, e j) := by
  have hh := Finset.sum_le_sum hs
  rw [Finset.sum_add_distrib,← Finset.sum_div,Finset.sum_add_distrib] at hh
  have he := sum_strictEntries hn hK J (fun x => e x.2.2)
  simp only [rowAverage_const hn hK] at he
  rw [he] at hh
  unfold signedColumn
  linarith only [hh,sum_column_step h₀]

end FPP3
