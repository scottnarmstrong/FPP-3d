module

public import FPP3.Prism.PassageCollision
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A bounded-energy shift of a three-dimensional group

A bump of radius comparable to r and height proportional to r^(-3/2)
has bounded Cameron–Martin energy. It perturbs the field uniformly
throughout the ball of radius r.
-/

public section

open MeasureTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

theorem volume_3d (x : Pt 2) {r : ℝ} (hr : 0 ≤ r) :
    volume.real (closedBall x r) = r ^ 3 * volume.real (ball (0 : Pt 2) 1) := by
  have h : Module.finrank ℝ (Pt 2) = 3 := by
    rw [(WithLp.linearEquiv 2 ℝ (ℝ × EuclideanSpace ℝ (Fin 2))).finrank_eq,
      Module.finrank_prod, finrank_euclideanSpace_fin, Module.finrank_self]
  rw [volume.addHaar_real_closedBall x hr, h]

theorem test_energy_bound {x : Pt 2} {r a : ℝ} (hr : 0 ≤ r)
    {u : 𝓓((⊤ : Opens (Pt 2)), ℝ)} (hs : tsupport ⇑u ⊆ closedBall x r)
    (hu : ∀ z, 0 ≤ u z ∧ u z ≤ a) :
    (∫ z, u z ^ 2) ≤ (r ^ 3 * volume.real (ball (0 : Pt 2) 1)) * a ^ 2 := by
  have hi : IntegrableOn (fun z => u z ^ 2) (closedBall x r) := by
    simpa only [sq] using (integrable_test_mul u u).integrableOn (s := closedBall x r)
  have he : (closedBall x r).indicator (fun z => u z ^ 2) = fun z => u z ^ 2 := by
    funext z
    by_cases hz : u z = 0
    · simp [Set.indicator, hz]
    exact indicator_of_mem (hs (subset_tsupport _ hz)) _
  calc
    (∫ z, u z ^ 2) = ∫ z in closedBall x r, u z ^ 2 := by
      rw [← integral_indicator measurableSet_closedBall, he]
    _ ≤ ∫ _ in closedBall x r, a ^ 2 :=
      setIntegral_mono_on hi (integrableOn_const measure_closedBall_lt_top.ne)
        measurableSet_closedBall fun z _ => pow_le_pow_left₀ (hu z).1 (hu z).2 _
    _ = _ := by rw [setIntegral_const, volume_3d x hr, smul_eq_mul]

theorem exists_test_bump (x : Pt 2) {r a : ℝ} (hr : 1 ≤ r) (ha : 0 ≤ a) :
    ∃ u : 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ z, 0 ≤ u z ∧ u z ≤ a) ∧
      tsupport ⇑u ⊆ closedBall x (3 * r) ∧
      ∀ z ∈ closedBall x r, ∀ y ∈ closedBall z 1, u y = a := by
  let b : ContDiffBump x :=
    { rIn := 2 * r
      rOut := 3 * r
      rIn_pos := by linarith
      rIn_lt_rOut := by linarith }
  let v : 𝓓((⊤ : Opens (Pt 2)), ℝ) := ⟨b, b.contDiff, b.hasCompactSupport, by simp⟩
  refine ⟨a • v, fun z => ?_, ?_, ?_⟩
  · change 0 ≤ a * b z ∧ a * b z ≤ a
    exact ⟨mul_nonneg ha b.nonneg, mul_le_of_le_one_right ha b.le_one⟩
  · have hs : tsupport ⇑(a • v) ⊆ tsupport ⇑b := by
      refine closure_mono fun z hz => ?_
      change a * b z ≠ 0 at hz
      exact right_ne_zero_of_mul hz
    rw [b.tsupport_eq] at hs
    exact hs
  intro z hz y hy
  have h : dist y x ≤ 2 * r := by
    have h' := (dist_triangle y z x).trans (add_le_add (mem_closedBall.mp hy) (mem_closedBall.mp hz))
    linarith
  change a * b y = a
  rw [b.one_of_mem_closedBall h, mul_one]

/-- At height 1/(I r √r) the bound is independent of the radius. -/
theorem normalized_bump_energy {I r : ℝ} (hI : 0 < I) (hr : 1 ≤ r) {x : Pt 2}
    {u : 𝓓((⊤ : Opens (Pt 2)), ℝ)} (hs : tsupport ⇑u ⊆ closedBall x (3 * r))
    (hu : ∀ z, 0 ≤ u z ∧ u z ≤ 1 / (I * r * √r)) :
    (∫ z, u z ^ 2) ≤ 27 * volume.real (ball (0 : Pt 2) 1) / I ^ 2 := by
  have hr' : 0 < r := zero_lt_one.trans_le hr
  refine (test_energy_bound (by positivity) hs hu).trans_eq ?_
  rw [div_pow, mul_pow (I * r), sq_sqrt hr'.le]
  field_simp
  ring

end FPP3
