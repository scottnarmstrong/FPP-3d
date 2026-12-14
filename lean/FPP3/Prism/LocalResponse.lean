module

public import FPP3.Prism.ResponseBound
import Mathlib.Tactic.Linarith

/-!
# One uniformly effective coordinate near each point

A smooth nonnegative kernel of positive integral can vanish at the
origin. Center the chosen cell near x − z, where z lies inside a
fixed patch on which the kernel stays positive.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}

theorem kernel_patch (hf : tsupport ⇑f ⊆ closedBall 0 1) (hi : 0 < ∫ y, f y) :
    ∃ (s κ : ℝ) (z : Pt 2), 0 < s ∧ s ≤ 1 / 8 ∧ 0 < κ ∧ ‖z‖ ≤ 1 ∧
      ∀ y, dist y z ≤ 4 * s → κ ≤ f y := by
  have hex : ∃ z, 0 < f z := by
    by_contra! h
    exact hi.not_ge (integral_nonpos h)
  obtain ⟨z,hz⟩ := hex
  have hz' := mem_closedBall_zero_iff.mp (hf (subset_tsupport _ hz.ne'))
  obtain ⟨r, hr, h⟩ := Metric.continuous_iff.mp f.continuous z (f z / 2) (by linarith)
  refine ⟨min (1 / 8) (r / 8), f z / 2, z, by positivity, min_le_left _ _,
    by linarith, hz', fun y hy => ?_⟩
  have hh : dist y z < r := by
    linarith only [hr, hy, min_le_right (1 / 8) (r / 8)]
  have he := h y hh
  rw [Real.dist_eq, abs_lt] at he
  linarith

theorem cellFamily_response_lower (hU : CellFamily s H I U)
    {κ : ℝ} {z : Pt 2} (hz : ∀ y, dist y z ≤ 4 * s → κ ≤ f y)
    {i : BoxGrid M} {x : Pt 2} (hx : dist (x - z) (boxPoint s i) ≤ 3 * s) :
    κ * I ≤ fieldResponse f (U i) x := by
  have hu := (U i).continuous.integrable_of_hasCompactSupport (U i).hasCompactSupport (μ := volume)
  rw [← (hU.2.2.2 i).2.2.1, ← integral_const_mul, fieldResponse_integral]
  refine integral_mono (hu.const_mul _) (integrable_test_mul
    (IsotropicVariance.TestFunction.reflectTranslate f x) (U i)) fun y => ?_
  by_cases hy : U i y = 0
  · simp [hy]
  have hh : dist (x - y) z ≤ 4 * s := by
    have hh := dist_triangle y (boxPoint s i) (x - z)
    rw [dist_comm (boxPoint s i) (x - z)] at hh
    have he : dist (x - y) z = dist y (x - z) := by
      simpa only [sub_sub_cancel] using (dist_sub_left x y (x-z))
    rw [he]
    linarith only [hx, hh, cellFamily_support hU hy, hU.1]
  exact mul_le_mul_of_nonneg_right (hz _ hh) (((hU.2.2.2 i).1 y).1)

theorem cellFamily_local_response (hU : CellFamily s H I U) (hs : s ≤ 1 / 8)
    {κ : ℝ} {z : Pt 2} (hz : ‖z‖ ≤ 1) (hz' : ∀ y, dist y z ≤ 4 * s → κ ≤ f y)
    {x : Pt 2} (hx : ‖x‖ + 1 ≤ s * M) :
    ∃ i : BoxGrid M, dist x (boxPoint s i) ≤ 2 ∧
      ∀ y, dist y x ≤ s → κ * I ≤ fieldResponse f (U i) y := by
  let i := boxCode M s (x - z)
  have he : dist (x-z) (boxPoint s i) ≤ 2 * s :=
    boxPoint_distance hU.1 ((norm_sub_le _ _).trans ((add_le_add le_rfl hz).trans hx))
  refine ⟨i, ?_, fun y hy => cellFamily_response_lower hU hz' ?_⟩
  · have hh := dist_triangle x (x-z) (boxPoint s i)
    rw [dist_eq_norm x (x-z), sub_sub_cancel] at hh
    linarith
  have hh := dist_triangle (y-z) (x-z) (boxPoint s i)
  rw [dist_sub_right] at hh
  linarith

end FPP3
