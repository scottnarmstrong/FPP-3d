module

public import FPP3.Prism.TripHeatBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Indexing a full column by triples of integers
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

noncomputable def arrayEntries (n : ℝ) (J : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  planeIndices n ×ˢ (exposureLevels n ×ˢ Finset.range (J+1))

noncomputable def entryPlane (n : ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  planeStart n + x.1

noncomputable def entryRadius (n : ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  rowRadius n x.2.2 x.2.1

theorem mem_arrayEntries :
    x ∈ arrayEntries n J ↔ x.1 ∈ planeIndices n ∧ x.2.1 ∈ exposureLevels n ∧
        x.2.2 ∈ Finset.range (J+1) := by
  simp only [arrayEntries,Finset.mem_product]

theorem sum_arrayEntries (n : ℝ) (J : ℕ) (F : ℕ × ℕ × ℕ → ℝ) :
    (∑ x ∈ arrayEntries n J, F x) = ∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), F (i,k,j) := by
  simp only [arrayEntries,Finset.sum_product]

theorem entryRadius_pos (n : ℝ) (x : ℕ × ℕ × ℕ) : 0 < entryRadius n x := by
  unfold entryRadius rowRadius firstRadius
  positivity

theorem sum_arrayEntries_eq (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (J : ℕ) (F : ℕ × ℕ × ℕ → ℝ) :
    (∑ x ∈ arrayEntries n J, F x) = arrayVolume n *
      (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => F (i,k,j))) := by
  rw [sum_arrayEntries,sum_rowAverage_eq hn hK]
  rfl

noncomputable def columnRemainder (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ) :
    (WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) → (BoxGrid M → ℝ) → ℝ :=
  tripRemainder U l f σ Q δ W c u n Γ sel (entryPlane n x) ψ β x.2.2 x.2.1

theorem columnRemainder_lip (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hx : x ∈ arrayEntries n J)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    EuclideanLipSq (remainderCost (stripEnergy f a b c D 1)) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x z) :=
  tripRemainder_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ'
    (hsmall _ (mem_arrayEntries.mp hx).2.1 _ (mem_arrayEntries.mp hx).2.2) hψ hβ hβ' z

end FPP3
