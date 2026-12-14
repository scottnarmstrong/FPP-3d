module

public import FPP3.Prism.ArcBound

/-!
# First and second order terms under a coordinatewise perturbation

The amplitude bound uses disjointness of the test supports. This
avoids counting the cells intersected by a randomly chosen path.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {D : ℝ}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {η : ℝ} {S : Set (Pt 2)}

theorem pathGradient_pair_sup (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D)
    (hS : MeasurableSet S) (hη : 0 ≤ η) (hv : ∀ i, |v i| ≤ η)
    (hv' : ∀ i, v i ≠ 0 → closedBall (boxPoint s i) 2 ⊆ S)
    (γ : RectifiableCurve (Pt 2)) (ν : WhiteNoiseConfig (Pt 2)) :
    |∑ i, v i * pathGradient f σ U γ ν i| ≤
      D * (η * (H * ∫ x, f x)) * occupiedLength γ S := by
  rw [pathGradient_pair hf hσ]
  have hg := continuous_noiseField hf ν
  have hq := fieldShift_continuous hf U v
  refine arcMean_abs_le_occupied
    (((hσ.continuous_deriv (by decide)).comp hg).mul hq) hS ?_ ?_
  · intro x
    rw [abs_mul]
    exact mul_le_mul (hD _) (cellFamily_shift_bound hU hpos hη hv x)
      (abs_nonneg _) ((abs_nonneg _).trans (hD 0))
  intro x hx
  simp only [cellFamily_shift_off hU hs hf hv' hx,mul_zero]

theorem pathCost_taylor_sup (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hp : ∀ t, 0 ≤ σ t) (hD : ∀ t, |deriv (deriv σ) t| ≤ D)
    (hS : MeasurableSet S) (hη : 0 ≤ η) (hv : ∀ i, |v i| ≤ η)
    (hv' : ∀ i, v i ≠ 0 → closedBall (boxPoint s i) 2 ⊆ S)
    (γ : RectifiableCurve (Pt 2)) (ν : WhiteNoiseConfig (Pt 2)) :
    |pathCost (convolutionDensity f σ (noiseShift U ν v)) γ -
      pathCost (convolutionDensity f σ ν) γ - ∑ i, v i * pathGradient f σ U γ ν i| ≤
      D * (η * (H * ∫ x, f x)) ^ 2 * occupiedLength γ S := by
  have hg := continuous_noiseField hf ν
  have hq := fieldShift_continuous hf U v
  have hi := (hσ.continuous.comp (hg.add hq)).sub (hσ.continuous.comp hg)
  have hj := ((hσ.continuous_deriv (by decide)).comp hg).mul hq
  have h₁ := arc_continuous_integrable γ hi
  have h₂ := arc_continuous_integrable γ hj
  simp only [Function.comp_apply,Pi.sub_apply,Pi.add_apply,Pi.mul_apply] at h₁ h₂
  rw [pathCost_shift_difference hf hσ.continuous hp, pathGradient_pair hf hσ, arcMean,
    arcMean, ← integral_sub h₁ h₂]
  refine arcMean_abs_le_occupied (hi.sub hj) hS ?_ ?_
  · intro x
    have hh := pow_le_pow_left₀ (abs_nonneg _) (cellFamily_shift_bound hU hpos hη hv x) 2
    rw [sq_abs] at hh
    exact (scalar_taylor hσ hD _ _).trans
      (mul_le_mul_of_nonneg_left hh ((abs_nonneg _).trans (hD 0)))
  intro x hx
  simp only [Pi.mul_apply,Pi.sub_apply,Function.comp_apply,Pi.add_apply,
    cellFamily_shift_off hU hs hf hv' hx,mul_zero,add_zero,sub_self]

end FPP3
