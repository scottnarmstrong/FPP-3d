module

public import FPP3.Prism.ArrayEntries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Array entries strictly before the terminal row
-/

@[expose] public section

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

noncomputable def strictEntries (n : ℝ) (J : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  planeIndices n ×ˢ (exposureLevels n ×ˢ Finset.range J)

theorem mem_strictEntries :
    x ∈ strictEntries n J ↔ x.1 ∈ planeIndices n ∧ x.2.1 ∈ exposureLevels n ∧ x.2.2 < J := by
  simp only [strictEntries,Finset.mem_product,Finset.mem_range]

theorem strictEntries_subset (n : ℝ) (J : ℕ) : strictEntries n J ⊆ arrayEntries n J := by
  intro x hx
  obtain ⟨hi,hk,hj⟩ := mem_strictEntries.mp hx
  exact mem_arrayEntries.mpr ⟨hi,hk,Finset.mem_range.mpr (by omega)⟩

theorem strictEntries_cost {F : ℕ × ℕ × ℕ → ℝ} (h : ∀ x, 0 ≤ F x) (n : ℝ) (J : ℕ) :
    (∑ x ∈ strictEntries n J, F x) ≤ ∑ x ∈ arrayEntries n J, F x :=
  Finset.sum_le_sum_of_subset_of_nonneg (strictEntries_subset n J) fun x _ _ => h x

theorem sum_strictEntries (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (J : ℕ) (F : ℕ × ℕ × ℕ → ℝ) :
    (∑ x ∈ strictEntries n J, F x) = arrayVolume n *
      (∑ j ∈ Finset.range J, rowAverage n (fun i k => F (i,k,j))) := by
  cases J with
  | zero => simp [strictEntries]
  | succ J => exact sum_arrayEntries_eq hn hK J F

def nextRowEntry (x : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := (x.1,x.2.1,x.2.2+1)

theorem nextRowEntry_mem (hx : x ∈ strictEntries n J) : nextRowEntry x ∈ arrayEntries n J := by
  obtain ⟨hi,hk,hj⟩ := mem_strictEntries.mp hx
  exact mem_arrayEntries.mpr ⟨hi,hk,Finset.mem_range.mpr (Nat.add_lt_add_right hj 1)⟩

theorem nextRowEntry_radius (n : ℝ) (x : ℕ × ℕ × ℕ) :
    entryRadius n (nextRowEntry x) = 2 * entryRadius n x := by
  unfold entryRadius nextRowEntry rowRadius
  push_cast
  ring

theorem sum_nextRowEntry (n : ℝ) (J : ℕ) (F : ℕ × ℕ × ℕ → ℝ) :
    (∑ x ∈ strictEntries n J, (F (nextRowEntry x) - F x)) =
      ∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, (F (i,k,J) - F (i,k,0)) := by
  simp only [strictEntries,Finset.sum_product,nextRowEntry]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ =>
    Finset.sum_range_sub (fun j => F (i,k,j)) J

end FPP3
