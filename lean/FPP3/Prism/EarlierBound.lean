module

public import FPP3.Prism.EarlierGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending a shifted array to a rectangle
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

theorem earlier_sum_le (hJ : J + youngLevel n ≤ scaleCount n) (hK : 20 ≤ scaleCount n) (hr : d ≤ youngLevel n)
    {F : ℕ × ℕ × ℕ → ℝ} (hF : ∀ x, 0 ≤ F x) :
    (∑ x ∈ olderEntries n J d, F x) ≤
      ∑ i ∈ planeIndices n, ∑ k ∈ Finset.range (scaleCount n), ∑ j ∈ Finset.range (scaleCount n+1), F (i,k,j) := by
  let X := planeIndices n ×ˢ (Finset.range (scaleCount n) ×ˢ Finset.range (scaleCount n+1))
  have hh : olderEntries n J d ⊆ X := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨hi,hk,hj⟩ := mem_arrayEntries.mp hy
    have hk' := Finset.mem_range.mp (exposureLevels_range hK hk)
    have hj' := Finset.mem_range.mp hj
    exact Finset.mem_product.mpr ⟨hi,Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr (by unfold olderEntry; dsimp only; omega),
       Finset.mem_range.mpr (by unfold olderEntry; dsimp only; omega)⟩⟩
  refine (Finset.sum_le_sum_of_subset_of_nonneg hh (fun x _ _ => hF x)).trans_eq ?_
  simp only [X,Finset.sum_product]

theorem full_sum_physical (n : ℝ) {F : ℕ → ℕ → ℝ} (hf : ∀ v k, 0 ≤ F v k) :
    (∑ k ∈ Finset.range (scaleCount n), ∑ j ∈ Finset.range (scaleCount n+1),
      F (physicalIndex n j k) k) ≤
      ∑ v ∈ physicalIndices n (scaleCount n), ∑ k ∈ Finset.range (scaleCount n), F v k := by
  rw [Finset.sum_comm (s := physicalIndices n (scaleCount n))]
  refine Finset.sum_le_sum fun k hk => ?_
  have hi : (Finset.range (scaleCount n+1)).image (fun j => physicalIndex n j k) ⊆
      physicalIndices n (scaleCount n) := by
    intro v hv
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hv
    rw [Finset.mem_range] at hk hj
    rw [physicalIndices,Finset.mem_range,physicalIndex]
    omega
  rw [← Finset.sum_image (f := fun v => F v k) (physicalIndex_inj n k).injOn]
  exact Finset.sum_le_sum_of_subset_of_nonneg hi (fun v _ _ => hf v k)

theorem earlier_physical_le (hJ : J + youngLevel n ≤ scaleCount n) (hK : 20 ≤ scaleCount n) (hr : d ≤ youngLevel n)
    {F : ℕ → ℕ → ℕ → ℝ} (hF : ∀ i v k, 0 ≤ F i v k) :
    (∑ x ∈ olderEntries n J d, F x.1 (physicalIndex n x.2.2 x.2.1) x.2.1) ≤
      ∑ i ∈ planeIndices n, ∑ v ∈ physicalIndices n (scaleCount n),
        ∑ k ∈ Finset.range (scaleCount n), F i v k :=
  (earlier_sum_le hJ hK hr (F := fun x => F x.1 (physicalIndex n x.2.2 x.2.1) x.2.1)
    (fun _ => hF _ _ _)).trans (Finset.sum_le_sum fun i _ => full_sum_physical n (hF i))

end FPP3
