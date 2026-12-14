module

public import FPP3.Prism.Refresh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The realized displacement after a fresh draw

The same original, auxiliary and fresh vectors are used for every
cut. The coordinate bound is simultaneous for the whole family.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  [Fintype ι] {U : ι → 𝓓((⊤ : Opens E), ℝ)} {a b : ι → ℝ}

/-- Coordinate change from redrawing the missing vector. -/
noncomputable def refreshVector (a b X Z Y : ι → ℝ) : ι → ℝ :=
  fun i => -(b i ^ 2) * X i + a i * b i * Z i + b i * Y i

theorem refreshNoise_shift (hU : OrthoTests U) (h : ∀ i, a i ^ 2 + b i ^ 2 = 1)
    (ν : WhiteNoiseConfig E) (x y : ι → ℝ) :
    refreshNoise U a b (ν, x) y = noiseShift U ν
      (refreshVector a b (noiseVector U ν) x y) := by
  let v := a * noiseVector U ν + b * x - noiseVector U ν
  let w := noiseVector U (noiseShift U ν v)
  have he : v + (a * w + b * y - w) = refreshVector a b (noiseVector U ν) x y := by
    unfold w
    rw [noiseVector_shift hU]
    funext i
    simp only [v, Pi.add_apply, Pi.mul_apply, Pi.sub_apply, refreshVector]
    linarith only [congrArg (fun z => z * noiseVector U ν i) (h i)]
  rw [refreshNoise, noiseObservation_shift, noiseObservation_shift, noiseShift_add]
  exact congrArg (noiseShift U ν) he

omit [Fintype ι] in
theorem refreshVector_bound (h : ∀ i, a i ^ 2 + b i ^ 2 = 1)
    {X Z Y : ι → ℝ} {D : ℝ}
    (hX : ∀ i, |X i| ≤ D) (hZ : ∀ i, |Z i| ≤ D) (hY : ∀ i, |Y i| ≤ D) (i : ι) :
    |refreshVector a b X Z Y i| ≤ 3 * |b i| * D := by
  have ha : |a i| ≤ 1 := by
    nlinarith only [sq_nonneg (b i), h i, sq_abs (a i)]
  have hb : |b i| ≤ 1 := by
    nlinarith only [sq_nonneg (a i), h i, sq_abs (b i)]
  have h₁ := mul_le_mul (mul_le_of_le_one_left (abs_nonneg (b i)) hb)
    (hX i) (abs_nonneg _) (abs_nonneg _)
  have h₂ := mul_le_mul (mul_le_of_le_one_left (abs_nonneg (b i)) ha)
    (hZ i) (abs_nonneg _) (abs_nonneg _)
  have h₃ := mul_le_mul_of_nonneg_left (hY i) (abs_nonneg (b i))
  rw [refreshVector]
  refine (abs_add_le _ _).trans ((add_le_add (abs_add_le _ _) le_rfl).trans ?_)
  simp only [abs_mul, abs_neg, sq]
  linarith only [h₁,h₂,h₃]

end FPP3
