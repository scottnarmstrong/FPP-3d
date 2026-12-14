module

public import FPP3.Prism.Bump
public import FPP3.Prism.TestProjection
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Compactly supported smooth coordinates at a fixed mesh

Use a nonnegative test function of unit spatial energy. Its translates
have the same height bound and positive integral.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open scoped Distributions

namespace FPP3

theorem exists_cell_template {s : ℝ} (hs : 0 < s) :
    ∃ (H : ℝ) (u : 𝓓((⊤ : Opens (Pt 2)), ℝ)), 0 < H ∧
      (∀ y, 0 ≤ u y ∧ u y ≤ H) ∧ tsupport ⇑u ⊆ closedBall 0 (s / 4) ∧
      0 < (∫ y, u y) ∧ (∫ y, u y ^ 2) = 1 := by
  let b : ContDiffBump (0 : Pt 2) :=
    { rIn := s / 8
      rOut := s / 4
      rIn_pos := by linarith
      rIn_lt_rOut := by linarith }
  let v : 𝓓((⊤ : Opens (Pt 2)), ℝ) := ⟨b, b.contDiff, b.hasCompactSupport, by simp⟩
  have hv : v 0 ≠ 0 := (b.one_of_mem_closedBall (mem_closedBall_self b.rIn_pos.le)).trans_ne
    one_ne_zero
  have hi : 0 < ∫ y, v y := v.continuous.integral_pos_of_hasCompactSupport_nonneg_nonzero
    v.hasCompactSupport (fun _ => b.nonneg) hv
  let A := ∫ y, v y ^ 2
  have hA : 0 < A := integral_sq_pos v hi
  let H := 1 / √A
  have hH : 0 < H := by unfold H; positivity
  refine ⟨H, H • v, hH, fun y => ?_, ?_, ?_, ?_⟩
  · exact ⟨mul_nonneg hH.le b.nonneg, mul_le_of_le_one_right hH.le b.le_one⟩
  · have h : tsupport ⇑(H • v) ⊆ tsupport ⇑b := by
      refine closure_mono fun y hy => ?_
      change H * b y ≠ 0 at hy
      exact right_ne_zero_of_mul hy
    rw [b.tsupport_eq] at h
    exact h
  · change 0 < ∫ y, H * v y
    rw [integral_const_mul]
    exact mul_pos hH hi
  change (∫ y, (H * v y) ^ 2) = 1
  simp_rw [mul_pow]
  rw [integral_const_mul]
  change H ^ 2 * A = 1
  unfold H
  rw [div_pow, Real.sq_sqrt hA.le]
  field_simp

theorem exists_cell_tests {s : ℝ} (hs : 0 < s) :
    ∃ (H I : ℝ) (U : Pt 2 → 𝓓((⊤ : Opens (Pt 2)), ℝ)), 0 < H ∧ 0 < I ∧
      ∀ x, (∀ y, 0 ≤ U x y ∧ U x y ≤ H) ∧ tsupport ⇑(U x) ⊆ closedBall x (s / 4) ∧
        (∫ y, U x y) = I ∧ (∫ y, U x y ^ 2) = 1 := by
  obtain ⟨H,u,hH,hu,hsupp,hi,he⟩ := exists_cell_template hs
  refine ⟨H, ∫ y, u y, IsotropicVariance.TestFunction.reflectTranslate u, hH, hi, fun x =>
    ⟨fun y => hu _, ?_, integral_sub_left_eq_self (⇑u) volume x, ?_⟩⟩
  · intro y hy
    have h : ⇑(IsotropicVariance.TestFunction.reflectTranslate u x) =
        ⇑u ∘ (Homeomorph.subLeft x) := rfl
    rw [h, tsupport_comp_eq_preimage] at hy
    have hh := hsupp hy
    simpa [dist_eq_norm, norm_sub_rev] using hh
  exact (integral_sub_left_eq_self (fun y => u y ^ 2) volume x).trans he

end FPP3
