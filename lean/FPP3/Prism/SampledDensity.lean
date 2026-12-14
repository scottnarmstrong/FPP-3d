module

public import FPP3.Prism.RedrawEvent
public import FPP3.Prism.ResponseTaylor
import Mathlib.Tactic.Linarith

/-!
# Density errors at a cut

A coordinate displacement bounded by a fixed amount changes the
density by at most a fixed multiple of this amount. Above the cut
plus two, a redraw has no effect on the convolution at all.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {D p d t δ : ℝ} {v : BoxGrid M → ℝ}

theorem cellFamily_density_error (hU : CellFamily s H I U) (hp : ∀ x, 0 ≤ f x)
    (hσ : ContDiff ℝ 2 σ) (hd : ∀ t, |deriv σ t| ≤ D) (hδ : 0 ≤ δ)
    (hv : ∀ i, |v i| ≤ δ) (ν : WhiteNoiseConfig (Pt 2)) (x : Pt 2) :
    |convolutionDensity f σ (noiseShift U ν v) x - convolutionDensity f σ ν x| ≤
      D * (δ * (H * ∫ y, f y)) := by
  rw [density_vector_shift]
  have hh := scalar_lipschitz (hσ.differentiable (by decide)) hd
    (noiseField f ν x) (noiseField f ν x + fieldShift f U v x)
  rw [add_sub_cancel_left] at hh
  exact hh.trans (mul_le_mul_of_nonneg_left (cellFamily_shift_bound hU hp hδ hv x)
    ((abs_nonneg _).trans (hd 0)))

theorem cellFamily_density_agree (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (σ : ℝ → ℝ)
    {x : Pt 2} (hv : ∀ i, v i ≠ 0 → 2 < dist x (boxPoint s i)) (ν : WhiteNoiseConfig (Pt 2)) :
    convolutionDensity f σ (noiseShift U ν v) x = convolutionDensity f σ ν x := by
  rw [density_vector_shift, cellFamily_shift_zero hU hs hf hv, add_zero]
  rfl

theorem cellFamily_density_match (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (σ : ℝ → ℝ)
    {w : BoxGrid M → ℝ} {x : Pt 2} (hv : ∀ i, v i ≠ w i → 2 < dist x (boxPoint s i))
    (ν : WhiteNoiseConfig (Pt 2)) :
    convolutionDensity f σ (noiseShift U ν v) x = convolutionDensity f σ (noiseShift U ν w) x := by
  have hh := cellFamily_density_agree (v := v-w) hU hs hf σ
    (fun i hi => hv i (sub_ne_zero.mp hi)) (noiseShift U ν w)
  rw [noiseShift_add, add_sub_cancel] at hh
  exact hh

theorem sampled_density_error (hU : CellFamily s H I U) (hf : ∀ x, 0 ≤ f x)
    (hσ : ContDiff ℝ 2 σ) (hd : ∀ t, |deriv σ t| ≤ D)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (ht : 0 ≤ t) (d : ℝ)
    {z : Drawing (BoxGrid M)} (hz : GoodDraw U t z) (x : Pt 2) :
    |convolutionDensity f σ (sampledNoise U (boxPoint s) p d z) x -
      convolutionDensity f σ z.1.1 x| ≤ D * (3 * √p * t * (H * ∫ y, f y)) := by
  rw [sampledNoise_shift (cellFamily_orthogonal hU) _ hp hp']
  exact cellFamily_density_error hU hf hσ hd (by positivity)
    (cutVector_bound _ hp hp' _ ht hz.1 hz.2.1 hz.2.2) _ _

theorem sampled_density_agree (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (σ : ℝ → ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (z : Drawing (BoxGrid M))
    {x : Pt 2} (hx : d + 2 < Pt.lon x) :
    convolutionDensity f σ (sampledNoise U (boxPoint s) p d z) x =
      convolutionDensity f σ z.1.1 x := by
  rw [sampledNoise_shift (cellFamily_orthogonal hU) _ hp hp']
  refine cellFamily_density_agree hU hs hf σ ?_ _
  intro i hi
  have hh : Pt.lon (boxPoint s i) ≤ d :=
    le_of_not_gt fun h => hi (cutVector_known h _ _ _ _)
  linarith only [hx, hh, (abs_le.mp (lon_abs_le_dist x (boxPoint s i))).2]

end FPP3
