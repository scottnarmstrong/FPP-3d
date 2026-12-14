module

public import FPP3.Reflection
public import Mathlib.MeasureTheory.Measure.Tilted
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Cameron–Martin translation of distribution-valued white noise

For a smooth compactly supported displacement, exponential tilting by its
white-noise coordinate translates the law of the whole random distribution.
The statement is on the original sample space. We use moment generating
functions of arbitrary test evaluations and uniqueness of the configuration
law.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions NNReal

namespace FPP3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasureSpace E]
  [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {W : Ω → WhiteNoiseConfig E}

theorem centered_gaussian_of_mgf [IsFiniteMeasure P] {X : Ω → ℝ} {v : ℝ≥0}
    (hm : AEMeasurable X P) (h : ∀ t : ℝ, mgf X P t = exp (v * t ^ 2 / 2)) :
    HasLaw X (gaussianReal 0 v) P := by
  have he : mgf id (gaussianReal 0 v) = mgf X P := by
    funext t
    simp only [mgf_id_gaussianReal, h, zero_mul, zero_add]
  have hc : complexMGF id (gaussianReal 0 v) = complexMGF X P := by
    funext z
    exact eqOn_complexMGF_of_mgf he (by simp)
  have heq := Measure.ext_of_complexMGF_eq aemeasurable_id hm hc
  rw [Measure.map_id] at heq
  exact ⟨hm, heq.symm⟩

omit [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem whiteNoise_mgf (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) (s : ℝ) :
    (∫ ω, exp (s * W ω u) ∂P) = exp ((∫ x, u x ^ 2) * s ^ 2 / 2) := by
  have h := mgf_gaussianReal (hW.2 u) s
  rw [Real.coe_toNNReal _ (integral_nonneg (fun _ => sq_nonneg _)), zero_mul, zero_add] at h
  exact h

omit [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem whiteNoise_exp (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    (∫ ω, exp (W ω u) ∂P) = exp ((∫ x, u x ^ 2) / 2) := by
  simpa only [one_mul, one_pow, mul_one] using whiteNoise_mgf hW u 1

omit [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem whiteNoise_exp_integrable (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    Integrable (fun ω => exp (W ω u)) P := by
  by_contra hn
  have h := whiteNoise_exp hW u
  rw [integral_undef hn] at h
  exact (exp_pos _).ne h

/-- Smooth Cameron–Martin direction regarded as a distribution. -/
noncomputable def noiseDisplacement (u : 𝓓((⊤ : Opens E), ℝ)) : WhiteNoiseConfig E :=
  Distribution.ofFun ⊤ (⇑u) volume ⊤

theorem noiseDisplacement_apply (u φ : 𝓓((⊤ : Opens E), ℝ)) :
    noiseDisplacement u φ = ∫ y, φ y * u y := by
  have h : LocallyIntegrableOn (⇑u) (↑(⊤ : Opens E)) volume :=
    u.continuous.locallyIntegrable.locallyIntegrableOn _
  rw [noiseDisplacement, Distribution.ofFun_apply h]
  rfl

omit [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem measurable_noise_add (V : WhiteNoiseConfig E) :
    Measurable (fun ν : WhiteNoiseConfig E => ν + V) :=
  measurable_of_evaluations fun φ =>
    (Infra.Example.measurable_whiteNoise_eval φ).add_const (V φ)

theorem integral_sq_test_add (u φ : 𝓓((⊤ : Opens E), ℝ)) (s : ℝ) :
    (∫ y, (u + s • φ) y ^ 2) = (∫ y, u y ^ 2) +
      (2 * s) * (∫ y, φ y * u y) + s ^ 2 * (∫ y, φ y ^ 2) := by
  have hu : Integrable (fun x => u x ^ 2) := by
    simpa only [sq] using integrable_test_mul u u
  have hφ : Integrable (fun x => φ x ^ 2) := by
    simpa only [sq] using integrable_test_mul φ φ
  have hc := (integrable_test_mul φ u).const_mul (2 * s)
  have hs : Integrable (fun y => u y ^ 2 + 2 * s * (φ y * u y)) := hu.add hc
  have he : (fun y => (u + s • φ) y ^ 2) =
      fun y => u y ^ 2 + (2 * s) * (φ y * u y) + s ^ 2 * φ y ^ 2 := by
    funext y
    change (u y + s * φ y) ^ 2 = _
    ring
  rw [he, integral_add hs (hφ.const_mul _), integral_add hu hc, integral_const_mul,
    integral_const_mul]

theorem whiteNoise_tilted_mgf (hW : IsWhiteNoise W P)
    (u φ : 𝓓((⊤ : Opens E), ℝ)) (s : ℝ) :
    mgf (fun ω => (W ω - noiseDisplacement u) φ) (P.tilted (fun ω => W ω u)) s =
      exp ((∫ y, φ y ^ 2) * s ^ 2 / 2) := by
  unfold mgf
  rw [integral_exp_tilted, whiteNoise_exp hW u]
  have he (ω) : exp (((fun x => W x u) + (fun x => s * (W x - noiseDisplacement u) φ)) ω) =
      exp (-(s * (∫ y, φ y * u y))) * exp (W ω (u + s • φ)) := by
    rw [← exp_add, map_add, map_smul, smul_eq_mul]
    change exp (W ω u + s * (W ω φ - noiseDisplacement u φ)) = _
    rw [noiseDisplacement_apply]
    congr 1
    ring
  simp_rw [he]
  rw [integral_const_mul, whiteNoise_exp hW _, integral_sq_test_add,
    ← exp_add, ← exp_sub]
  congr 1
  ring

/-- Under the tilted measure, subtracting the deterministic displacement
restores the original centered white-noise law. -/
theorem whiteNoise_tilted_centered (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    IsWhiteNoise (fun ω => W ω - noiseDisplacement u) (P.tilted (fun ω => W ω u)) := by
  have hm (φ) : Measurable (fun ω => (W ω - noiseDisplacement u) φ) :=
    (measurable_eval hW φ).sub_const _
  refine ⟨measurable_of_evaluations hm, fun φ => centered_gaussian_of_mgf (hm φ).aemeasurable ?_⟩
  intro s
  rw [Real.coe_toNNReal _ (integral_nonneg (fun _ => sq_nonneg _))]
  exact whiteNoise_tilted_mgf hW u φ s

theorem whiteNoise_tilted_law (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ)) :
    (P.tilted (fun ω => W ω u)).map W =
      P.map (fun ω => W ω + noiseDisplacement u) := by
  have hv := whiteNoise_tilted_centered hW u
  have h := congrArg (Measure.map (fun ν => ν + noiseDisplacement u)) (law_eq hv hW)
  rw [Measure.map_map (measurable_noise_add _) hv.1,
    Measure.map_map (measurable_noise_add _) hW.1] at h
  simpa only [Function.comp_def, sub_add_cancel] using h

end FPP3
