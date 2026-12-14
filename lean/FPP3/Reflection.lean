module

public import IsotropicVariance.Infra.WhiteNoiseProps.Motion
public import IsotropicVariance.Infra.WhiteNoiseProps.Covariance
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Reflecting a single white-noise coordinate

Pair each configuration with the configuration obtained by reversing a single
test-function coordinate. The proof uses the defining white-noise law, so
the transformation is available on an arbitrary ambient probability space.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasureSpace E]
  [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {W : Ω → WhiteNoiseConfig E}

/-- A test function with nonzero integral gives a nondegenerate Gaussian coordinate. -/
theorem integral_sq_pos (u : 𝓓((⊤ : Opens E), ℝ)) (hu : 0 < ∫ x, u x) :
    0 < ∫ x, u x ^ 2 := by
  have hint : Integrable (fun x => u x ^ 2) := by
    simpa only [pow_two] using integrable_test_mul u u
  refine lt_of_le_of_ne (integral_nonneg (fun _ => sq_nonneg _)) ?_
  intro h
  have he := (integral_eq_zero_iff_of_nonneg (fun _ => sq_nonneg _) hint).mp h.symm
  have hz : ⇑u =ᵐ[volume] 0 := by
    filter_upwards [he] with x hx
    exact sq_eq_zero_iff.mp hx
  have hz' : (∫ x, u x) = 0 := by
    rw [integral_congr_ae hz, Pi.zero_def, integral_zero]
  exact hu.ne' hz'

/-- Reflection in the hyperplane orthogonal to the test function `u`. -/
noncomputable def reflectNoise (u : 𝓓((⊤ : Opens E), ℝ)) (ν : WhiteNoiseConfig E) :
    WhiteNoiseConfig E :=
  ν - (2 * ν u / (∫ x, u x ^ 2)) • Distribution.ofFun ⊤ (⇑u) volume ⊤

theorem reflectNoise_apply (u φ : 𝓓((⊤ : Opens E), ℝ)) (ν : WhiteNoiseConfig E) :
    reflectNoise u ν φ = ν φ - (2 * ν u / (∫ x, u x ^ 2)) * (∫ x, φ x * u x) := by
  have hu : LocallyIntegrableOn (⇑u) (↑(⊤ : Opens E)) volume :=
    u.continuous.locallyIntegrable.locallyIntegrableOn _
  change ν φ - _ * (Distribution.ofFun (⊤ : Opens E) (⇑u) volume ⊤) φ = _
  rw [Distribution.ofFun_apply hu]
  rfl

theorem reflectNoise_coordinate (u : 𝓓((⊤ : Opens E), ℝ)) (hu : 0 < ∫ x, u x ^ 2)
    (ν : WhiteNoiseConfig E) : reflectNoise u ν u = -ν u := by
  rw [reflectNoise_apply]
  simp_rw [← pow_two]
  rw [div_mul_cancel₀ _ hu.ne']
  ring

private theorem reflect_integral_sq (u φ : 𝓓((⊤ : Opens E), ℝ)) (hu : 0 < ∫ x, u x ^ 2) :
    let a := 2 * (∫ x, φ x * u x) / (∫ x, u x ^ 2)
    (∫ x, (φ - a • u) x ^ 2) = ∫ x, φ x ^ 2 := by
  intro a
  have hφ : Integrable (fun x => φ x ^ 2) := by
    simpa only [pow_two] using integrable_test_mul φ φ
  have hu' : Integrable (fun x => u x ^ 2) := by
    simpa only [pow_two] using integrable_test_mul u u
  have hp : (fun x => (φ - a • u) x ^ 2) =
      fun x => φ x ^ 2 - (2 * a) * (φ x * u x) + a ^ 2 * u x ^ 2 := by
    funext x
    change (φ x - a * u x) ^ 2 = _
    ring
  have hcross := (integrable_test_mul φ u).const_mul (2 * a)
  have hs : Integrable (fun x => φ x ^ 2 - 2 * a * (φ x * u x)) := hφ.sub hcross
  rw [hp, integral_add hs (hu'.const_mul (a ^ 2)), integral_sub hφ hcross,
    integral_const_mul, integral_const_mul]
  dsimp [a]
  generalize (∫ x, φ x * u x) = b
  generalize (∫ x, u x ^ 2) = d at hu ⊢
  field_simp
  ring

/-- The transformation preserves the full white-noise law, including its joint marginals. -/
theorem reflectNoise_isWhiteNoise (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ))
    (hu : 0 < ∫ x, u x ^ 2) : IsWhiteNoise (fun ω => reflectNoise u (W ω)) P := by
  have heq (φ : 𝓓((⊤ : Opens E), ℝ)) :
      (fun ω => reflectNoise u (W ω) φ) =
        fun ω => W ω (φ - (2 * (∫ x, φ x * u x) / (∫ x, u x ^ 2)) • u) := by
    funext ω
    rw [reflectNoise_apply, map_sub, map_smul, smul_eq_mul]
    ring
  constructor
  · apply measurable_of_evaluations
    intro φ
    rw [heq φ]
    exact measurable_eval hW _
  · intro φ
    rw [heq φ]
    have h := hW.2 (φ - (2 * (∫ x, φ x * u x) / (∫ x, u x ^ 2)) • u)
    rw [reflect_integral_sq u φ hu] at h
    exact h

theorem reflectNoise_law_eq (hW : IsWhiteNoise W P) (u : 𝓓((⊤ : Opens E), ℝ))
    (hu : 0 < ∫ x, u x ^ 2) : P.map (fun ω => reflectNoise u (W ω)) = P.map W :=
  law_eq (reflectNoise_isWhiteNoise hW u hu) hW

end FPP3
