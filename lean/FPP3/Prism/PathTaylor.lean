module

public import FPP3.Prism.PathGradient
import Mathlib.Tactic.Ring

/-!
# Uniform quadratic remainder for the travel cost

The second-order error for a fixed curve depends on the maximum
local arclength and the squared displacement. Its coefficient is
independent of the trip length and of the size of the box.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {γ : RectifiableCurve (Pt 2)} {K : ℝ}
  {σ : ℝ → ℝ} {D : ℝ}

theorem pathCost_shift_difference (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (hp : ∀ t, 0 ≤ σ t) (γ : RectifiableCurve (Pt 2))
    (ν : WhiteNoiseConfig (Pt 2)) (v : ι → ℝ) :
    pathCost (convolutionDensity f σ (noiseShift U ν v)) γ -
      pathCost (convolutionDensity f σ ν) γ =
    arcMean γ (fun x => σ (noiseField f ν x + fieldShift f U v x) - σ (noiseField f ν x)) := by
  have hc (ν) : Continuous (convolutionDensity f σ ν) := hσ.comp (continuous_noiseField hf ν)
  rw [pathCost_integral γ (hc _).measurable (fun _ => hp _),
    pathCost_integral γ (hc _).measurable (fun _ => hp _),
    ← integral_sub (arc_continuous_integrable γ (hc _)) (arc_continuous_integrable γ (hc _))]
  simp only [density_vector_shift]
  rfl

theorem pathCost_taylor (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (hp : ∀ t, 0 ≤ σ t) (hd : ∀ t, |deriv (deriv σ) t| ≤ D)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K)
    (ν : WhiteNoiseConfig (Pt 2)) (v : ι → ℝ) :
    |pathCost (convolutionDensity f σ (noiseShift U ν v)) γ -
      pathCost (convolutionDensity f σ ν) γ - ∑ i, v i * pathGradient f σ U γ ν i| ≤
      D * (K * (∫ y, f y ^ 2)) * (∑ i, v i ^ 2) := by
  let q := fieldShift f U v
  have hg := continuous_noiseField hf ν
  have hq := fieldShift_continuous hf U v
  have hi := arc_continuous_integrable γ
    ((hσ.continuous.comp (hg.add hq)).sub (hσ.continuous.comp hg))
  have hj := arc_continuous_integrable γ (((hσ.continuous_deriv (by decide)).comp hg).mul hq)
  have hk := arc_continuous_integrable γ (hq.pow 2)
  simp only [Function.comp_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.pow_apply] at hi hj hk
  rw [pathCost_shift_difference hf hσ.continuous hp, pathGradient_pair hf hσ, arcMean,
    arcMean, ← integral_sub hi hj]
  refine abs_integral_le_integral_abs.trans ?_
  calc
    _ ≤ ∫ t, D * (q (γ.toFun t)) ^ 2 ∂γ.arcLengthMeasure :=
      integral_mono (hi.sub hj).abs (hk.const_mul D) fun t => scalar_taylor hσ hd _ _
    _ = D * arcMean γ (fun x => fieldShift f U v x ^ 2) := integral_const_mul _ _
    _ ≤ D * ((∑ i, v i ^ 2) * K * ∫ y, f y ^ 2) :=
      mul_le_mul_of_nonneg_left (arc_fieldShift_square hf hU hu hK v)
        ((abs_nonneg _).trans (hd 0))
    _ = _ := by ring

end FPP3
