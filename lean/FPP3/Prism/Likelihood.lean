module

public import FPP3.Prism.CameronMartin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Gaussian likelihood ratios as tests

The mean is one and the second moment is the exponential of the squared
spatial norm. The change-of-measure formula holds for all observables
measurable up to completion under the configuration law.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasureSpace E]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {W : Ω → WhiteNoiseConfig E}

noncomputable def noiseLikelihood (u : 𝓓((⊤ : Opens E), ℝ)) (ν : WhiteNoiseConfig E) : ℝ :=
  exp (ν u - (∫ x, u x ^ 2) / 2)

theorem measurable_noiseLikelihood (u : 𝓓((⊤ : Opens E), ℝ)) :
    Measurable (noiseLikelihood u) :=
  ((Infra.Example.measurable_whiteNoise_eval u).sub_const _).exp

theorem noiseLikelihood_mean (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    (∫ ω, noiseLikelihood u (W ω) ∂P) = 1 := by
  simp_rw [noiseLikelihood, exp_sub]
  rw [integral_div, whiteNoise_exp hW u, div_self (exp_pos _).ne']

theorem noiseLikelihood_second_moment (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    (∫ ω, noiseLikelihood u (W ω) ^ 2 ∂P) = exp (∫ x, u x ^ 2) := by
  have he (ω) : noiseLikelihood u (W ω) ^ 2 =
      exp (2 * W ω u) / exp (∫ x, u x ^ 2) := by
    rw [noiseLikelihood, sq, ← exp_add, ← exp_sub]
    congr 1
    ring
  simp_rw [he]
  rw [integral_div, whiteNoise_mgf hW u 2, ← exp_sub]
  congr 1
  ring

theorem noiseLikelihood_memLp (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    MemLp (fun ω => noiseLikelihood u (W ω)) 2 P := by
  have hm : Measurable (fun ω => noiseLikelihood u (W ω)) :=
    (measurable_noiseLikelihood u).comp hW.1
  rw [memLp_two_iff_integrable_sq hm.aestronglyMeasurable]
  by_contra hn
  have h := noiseLikelihood_second_moment hW u
  rw [integral_undef hn] at h
  exact (exp_pos _).ne h

theorem noiseLikelihood_centered_second (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    (∫ ω, (noiseLikelihood u (W ω) - 1) ^ 2 ∂P) = exp (∫ x, u x ^ 2) - 1 := by
  let : IsProbabilityMeasure P := isProbabilityMeasure hW
  have h := noiseLikelihood_memLp hW u
  have hv := variance_eq_integral h.aemeasurable
  rw [noiseLikelihood_mean hW u, variance_eq_sub h, noiseLikelihood_mean hW u, one_pow] at hv
  simpa only [Pi.pow_apply, noiseLikelihood_second_moment hW u] using hv.symm

variable [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]

theorem likelihood_product (u v : 𝓓((⊤ : Opens E), ℝ)) (ν : WhiteNoiseConfig E) :
    noiseLikelihood u ν * noiseLikelihood v ν =
      exp (∫ x, v x * u x) * noiseLikelihood (u + v) ν := by
  have hs := integral_sq_test_add u v 1
  rw [one_smul] at hs
  unfold noiseLikelihood
  rw [← exp_add, ← exp_add, map_add, hs]
  congr 1
  ring

theorem noiseLikelihood_pair (hW : IsWhiteNoise W P) (u v : 𝓓((⊤ : Opens E), ℝ)) :
    (∫ ω, noiseLikelihood u (W ω) * noiseLikelihood v (W ω) ∂P) =
      exp (∫ x, v x * u x) := by
  simp_rw [likelihood_product]
  rw [integral_const_mul, noiseLikelihood_mean hW _, mul_one]

theorem whiteNoise_translation_ac (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    P.map (fun ω => W ω + noiseDisplacement u) ≪ P.map W := by
  rw [← whiteNoise_tilted_law hW u]
  exact (tilted_absolutelyContinuous _ _).map hW.1

theorem whiteNoise_translation_integral (hW : IsWhiteNoise W P)
    (u : 𝓓((⊤ : Opens E), ℝ)) {F : WhiteNoiseConfig E → ℝ}
    (hF : AEMeasurable F (P.map W)) :
    (∫ ω, F (W ω + noiseDisplacement u) ∂P) =
      ∫ ω, noiseLikelihood u (W ω) * F (W ω) ∂P := by
  have h₁ := hF.mono_ac (whiteNoise_translation_ac hW u)
  have h₂ := hF.mono_ac ((tilted_absolutelyContinuous P (fun ω => W ω u)).map hW.1)
  have hm : Measurable (fun ω => W ω + noiseDisplacement u) :=
    (measurable_noise_add _).comp hW.1
  rw [← integral_map hm.aemeasurable h₁.aestronglyMeasurable,
    ← whiteNoise_tilted_law hW u, integral_map hW.1.aemeasurable h₂.aestronglyMeasurable,
    integral_tilted, whiteNoise_exp hW u]
  simp only [smul_eq_mul, noiseLikelihood, exp_sub]

end FPP3
