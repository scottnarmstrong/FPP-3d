module

public import FPP3.Prism.Coordinates
public import IsotropicVariance.Infra.Example.LocalDensity
import Mathlib.Tactic.Linarith

/-!
# Displacing the Gaussian convolution field

The coefficient vector at a point has uniformly bounded squared
Euclidean norm by Bessel's inequality. Each coefficient vanishes
when its center is more than two units away.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {m : ℕ} {ι : Type*}

noncomputable def noiseField (f : 𝓓((⊤ : Opens (Pt m)), ℝ))
    (ν : WhiteNoiseConfig (Pt m)) (x : Pt m) : ℝ :=
  ν (IsotropicVariance.TestFunction.reflectTranslate f x)

noncomputable def fieldResponse (f u : 𝓓((⊤ : Opens (Pt m)), ℝ)) : Pt m → ℝ :=
  noiseField f (noiseDisplacement u)

noncomputable def fieldShift [Fintype ι] (f : 𝓓((⊤ : Opens (Pt m)), ℝ))
    (U : ι → 𝓓((⊤ : Opens (Pt m)), ℝ)) (v : ι → ℝ) (x : Pt m) : ℝ :=
  ∑ i, v i * fieldResponse f (U i) x

variable {f u : 𝓓((⊤ : Opens (Pt m)), ℝ)} {U : ι → 𝓓((⊤ : Opens (Pt m)), ℝ)}

theorem fieldResponse_integral (f u : 𝓓((⊤ : Opens (Pt m)), ℝ)) (x : Pt m) :
    fieldResponse f u x = ∫ y, f (x - y) * u y :=
  noiseDisplacement_apply _ _

theorem fieldResponse_continuous (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (u : 𝓓((⊤ : Opens (Pt m)), ℝ)) : Continuous (fieldResponse f u) :=
  Infra.Example.continuous_convolution f hs _

theorem fieldResponse_nonneg (hp : ∀ x, 0 ≤ f x) (hu : ∀ y, 0 ≤ u y) (x : Pt m) :
    0 ≤ fieldResponse f u x := by
  rw [fieldResponse_integral]
  exact integral_nonneg fun y => mul_nonneg (hp _) (hu _)

theorem fieldResponse_zero (hs : tsupport ⇑f ⊆ closedBall 0 1) {z x : Pt m}
    (hu : tsupport ⇑u ⊆ closedBall z 1) (hx : 2 < dist x z) :
    fieldResponse f u x = 0 := by
  have he : (fun y => f (x - y) * u y) = fun _ => 0 := by
    funext y
    by_cases hy : u y = 0
    · rw [hy, mul_zero]
    have hn : f (x - y) = 0 := by
      by_contra hf
      have hh := hs (subset_tsupport _ hf)
      rw [mem_closedBall, dist_zero_right, ← dist_eq_norm] at hh
      linarith only [hx, hh, dist_triangle x y z,
        mem_closedBall.mp (hu (subset_tsupport _ hy))]
    rw [hn, zero_mul]
  rw [fieldResponse_integral, he, integral_zero]

variable [Fintype ι]

theorem fieldResponse_bessel (hU : OrthoTests U) (f : 𝓓((⊤ : Opens (Pt m)), ℝ)) (x : Pt m) :
    ∑ i, fieldResponse f (U i) x ^ 2 ≤ ∫ y, f y ^ 2 :=
  (test_bessel hU (IsotropicVariance.TestFunction.reflectTranslate f x)).trans_eq
    (integral_sub_left_eq_self (fun y => f y ^ 2) volume x)

theorem noiseField_shift (f : 𝓓((⊤ : Opens (Pt m)), ℝ))
    (U : ι → 𝓓((⊤ : Opens (Pt m)), ℝ)) (ν : WhiteNoiseConfig (Pt m)) (v : ι → ℝ) (x : Pt m) :
    noiseField f (noiseShift U ν v) x = noiseField f ν x + fieldShift f U v x :=
  noiseShift_apply _ _ _ _

theorem density_vector_shift (f : 𝓓((⊤ : Opens (Pt m)), ℝ)) (σ : ℝ → ℝ)
    (U : ι → 𝓓((⊤ : Opens (Pt m)), ℝ)) (ν : WhiteNoiseConfig (Pt m)) (v : ι → ℝ) (x : Pt m) :
    convolutionDensity f σ (noiseShift U ν v) x = σ (noiseField f ν x + fieldShift f U v x) :=
  congrArg σ (noiseField_shift f U ν v x)

theorem fieldShift_continuous (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (U : ι → 𝓓((⊤ : Opens (Pt m)), ℝ)) (v : ι → ℝ) : Continuous (fieldShift f U v) :=
  continuous_finsetSum _ fun _ _ => continuous_const.mul (fieldResponse_continuous hs _)

end FPP3
