module

public import FPP3.Prism.ArcEnergy
public import FPP3.Prism.ResponseTaylor

/-!
# First variation along a fixed curve

The path is held fixed while translating the underlying distribution.
The gradient components are ordinary real arc integrals.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*}

noncomputable def pathGradient (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (γ : RectifiableCurve (Pt 2))
    (ν : WhiteNoiseConfig (Pt 2)) (i : ι) : ℝ :=
  arcMean γ fun x => deriv σ (noiseField f ν x) * fieldResponse f (U i) x

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}

theorem continuous_noiseField (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (ν : WhiteNoiseConfig (Pt 2)) : Continuous (noiseField f ν) :=
  Infra.Example.continuous_convolution f hf _

theorem pathGradient_integrable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (u : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (γ : RectifiableCurve (Pt 2)) (ν : WhiteNoiseConfig (Pt 2)) :
    Integrable (fun t => deriv σ (noiseField f ν (γ.toFun t)) * fieldResponse f u (γ.toFun t))
      γ.arcLengthMeasure :=
  arc_continuous_integrable γ (((hσ.continuous_deriv (by decide)).comp
    (continuous_noiseField hf ν)).mul (fieldResponse_continuous hf u))

theorem measurable_pathGradient (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (γ : RectifiableCurve (Pt 2)) :
    Measurable (pathGradient f σ U γ) := by
  apply Measurable.of_eval
  intro i
  let g := fun (ν : WhiteNoiseConfig (Pt 2)) t =>
    deriv σ (noiseField f ν (γ.clamped t)) * fieldResponse f (U i) (γ.clamped t)
  have he : (fun ν => pathGradient f σ U γ ν i) =
      fun ν => ∫ t, g ν t ∂γ.arcLengthMeasure := by
    funext ν
    refine integral_congr_ae (γ.ae_mem_Icc.mono ?_)
    intro t ht
    simp only [g, γ.clamped_eq ht]
  rw [he]
  have hm : StronglyMeasurable (Function.uncurry g) := by
    refine Measurable.stronglyMeasurable (Measurable.mul ?_ ?_)
    · exact (hσ.continuous_deriv (by decide)).measurable.comp
        ((Infra.Example.measurable_convolution f hf).comp
          (measurable_fst.prodMk (γ.continuous_clamped.measurable.comp measurable_snd)))
    exact (fieldResponse_continuous hf (U i)).measurable.comp
      (γ.continuous_clamped.measurable.comp measurable_snd)
  exact hm.integral_prod_right.measurable

theorem pathGradient_pair [Fintype ι] (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (γ : RectifiableCurve (Pt 2))
    (ν : WhiteNoiseConfig (Pt 2)) (v : ι → ℝ) :
    ∑ i, v i * pathGradient f σ U γ ν i =
      arcMean γ (fun x => deriv σ (noiseField f ν x) * fieldShift f U v x) := by
  unfold pathGradient arcMean
  simp_rw [← integral_const_mul]
  rw [← integral_finsetSum _ (fun i _ =>
    (pathGradient_integrable hf hσ (U i) γ ν).const_mul (v i))]
  simp only [fieldShift, Finset.mul_sum, mul_left_comm]

end FPP3
