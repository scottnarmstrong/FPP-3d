module

public import FPP3.Prism.PathTaylor
import Mathlib.Tactic.Ring

/-!
# First-order bounds on a set of coordinates

When displacements act only on a region with at most R units of
local time, both the cost difference and the gradient pairing have
Euclidean Lipschitz bound proportional to the square root of R.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {γ : RectifiableCurve (Pt 2)} {K : ℝ}
  {σ : ℝ → ℝ} {D : ℝ} {S : Set (Pt 2)} {R : ℝ} {v : ι → ℝ}

theorem arc_response_square (hf : tsupport ⇑f ⊆ closedBall 0 1) (hU : OrthoTests U)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K)
    (hS : MeasurableSet S) (hR : 0 < R) (hγ : occupiedLength γ S ≤ R)
    (hv : ∀ i, v i ≠ 0 → closedBall (C i) 2 ⊆ S)
    {g : Pt 2 → ℝ} (hg : Continuous g) (h : ∀ x, |g x| ≤ D * |fieldShift f U v x|) :
    arcMean γ g ^ 2 ≤ R * (D ^ 2 * K * (∫ y, f y ^ 2)) * (∑ i, v i ^ 2) := by
  let q := fun x => D ^ 2 * fieldShift f U v x ^ 2
  have hq : Continuous q := continuous_const.mul ((fieldShift_continuous hf U v).pow _)
  have he (x) : g x ^ 2 ≤ q x := by
    have hh := pow_le_pow_left₀ (abs_nonneg _) (h x) 2
    simpa only [sq_abs, mul_pow, q] using hh
  have hz (x) (hx : x ∉ S) : g x = 0 := by
    have hh : fieldShift f U v x = 0 := by
      refine Finset.sum_eq_zero fun i _ => ?_
      by_cases hi : v i = 0
      · rw [hi, zero_mul]
      have hd : 2 < dist x (C i) :=
        lt_of_not_ge fun e => hx (hv i hi (mem_closedBall.mpr e))
      rw [fieldResponse_zero hf (hu i) hd, mul_zero]
    have hn := h x
    rw [hh, abs_zero, mul_zero] at hn
    exact abs_nonpos_iff.mp hn
  refine (arc_square_on_region hg hq hS hR hγ he hz).trans ?_
  have hi : arcMean γ q = D ^ 2 * arcMean γ (fun x => fieldShift f U v x ^ 2) :=
    integral_const_mul _ _
  rw [hi]
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (arc_fieldShift_square hf hU hu hK v) (sq_nonneg _)) hR.le).trans_eq ?_
  ring

theorem pathCost_lipschitz_sq (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (hp : ∀ t, 0 ≤ σ t) (hd : ∀ t, |deriv σ t| ≤ D)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K)
    (hS : MeasurableSet S) (hR : 0 < R) (hγ : occupiedLength γ S ≤ R)
    (hv : ∀ i, v i ≠ 0 → closedBall (C i) 2 ⊆ S) (ν : WhiteNoiseConfig (Pt 2)) :
    (pathCost (convolutionDensity f σ (noiseShift U ν v)) γ -
      pathCost (convolutionDensity f σ ν) γ) ^ 2 ≤
        R * (D ^ 2 * K * (∫ y, f y ^ 2)) * (∑ i, v i ^ 2) := by
  rw [pathCost_shift_difference hf hσ.continuous hp]
  have hg := continuous_noiseField hf ν
  refine arc_response_square hf hU hu hK hS hR hγ hv
    ((hσ.continuous.comp (hg.add (fieldShift_continuous hf U v))).sub
      (hσ.continuous.comp hg)) ?_
  intro x
  simpa only [add_sub_cancel_left] using scalar_lipschitz (hσ.differentiable (by decide)) hd
    (noiseField f ν x) (noiseField f ν x + fieldShift f U v x)

theorem pathGradient_pair_sq (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (hd : ∀ t, |deriv σ t| ≤ D) (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K)
    (hS : MeasurableSet S) (hR : 0 < R) (hγ : occupiedLength γ S ≤ R)
    (hv : ∀ i, v i ≠ 0 → closedBall (C i) 2 ⊆ S) (ν : WhiteNoiseConfig (Pt 2)) :
    (∑ i, v i * pathGradient f σ U γ ν i) ^ 2 ≤
      R * (D ^ 2 * K * (∫ y, f y ^ 2)) * (∑ i, v i ^ 2) := by
  rw [pathGradient_pair hf hσ]
  refine arc_response_square hf hU hu hK hS hR hγ hv
    (((hσ.continuous_deriv (by decide)).comp (continuous_noiseField hf ν)).mul
      (fieldShift_continuous hf U v)) ?_
  intro x
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_right (hd _) (abs_nonneg _)

end FPP3
