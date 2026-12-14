module

public import FPP3.Prism.BoxGrid
public import FPP3.Prism.SmoothCell
import Mathlib.Tactic.Linarith

/-!
# Disjoint orthonormal coordinates in a finite box

The smooth tests are supported strictly inside disjoint grid balls.
The pointwise sum is bounded independently of the size of the box.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ}

def CellFamily (s H I : ℝ) (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) : Prop :=
  0 < s ∧ 0 < H ∧ 0 < I ∧
  ∀ i, (∀ y, 0 ≤ U i y ∧ U i y ≤ H) ∧ tsupport ⇑(U i) ⊆ closedBall (boxPoint s i) (s / 4) ∧
    (∫ y, U i y) = I ∧ (∫ y, U i y ^ 2) = 1

variable {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}

theorem exists_cell_family (hs : 0 < s) :
    ∃ H I : ℝ, 0 < H ∧ 0 < I ∧ ∀ M : ℕ,
      ∃ U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ), CellFamily s H I U := by
  obtain ⟨H,I,V,hH,hI,hV⟩ := exists_cell_tests hs
  exact ⟨H,I,hH,hI,fun _ => ⟨fun i => V (boxPoint s i), hs,hH,hI,fun i => hV _⟩⟩

theorem cellFamily_support (hU : CellFamily s H I U) {i : BoxGrid M} {x : Pt 2}
    (hx : U i x ≠ 0) : dist x (boxPoint s i) ≤ s / 4 :=
  mem_closedBall.mp ((hU.2.2.2 i).2.1 (subset_tsupport _ hx))

theorem cellFamily_disjoint (hU : CellFamily s H I U) {i j : BoxGrid M} (h : i ≠ j)
    {x : Pt 2} (hx : U i x ≠ 0) : U j x = 0 := by
  by_contra hy
  have hh := dist_triangle (boxPoint s i) x (boxPoint s j)
  rw [dist_comm (boxPoint s i) x] at hh
  linarith only [hU.1, boxPoint_separation hU.1 h,
    cellFamily_support hU hx, cellFamily_support hU hy, hh]

theorem cellFamily_orthogonal (hU : CellFamily s H I U) : OrthoTests U := by
  refine ⟨fun i => (hU.2.2.2 i).2.2.2, fun i j h => ?_⟩
  have he : (fun x => U i x * U j x) = fun _ => 0 := by
    funext x
    by_cases hx : U i x = 0
    · rw [hx, zero_mul]
    rw [cellFamily_disjoint hU h hx, mul_zero]
  rw [he, integral_zero]

theorem cellFamily_sum (hU : CellFamily s H I U) (x : Pt 2) :
    ∑ i, U i x ≤ H := by
  by_cases hh : ∃ i, U i x ≠ 0
  · obtain ⟨i,hi⟩ := hh
    rw [Finset.sum_eq_single i (fun j _ hj => cellFamily_disjoint hU hj.symm hi) (by simp)]
    exact ((hU.2.2.2 i).1 x).2
  push Not at hh
  simp only [hh, Finset.sum_const_zero, hU.2.1.le]

end FPP3
