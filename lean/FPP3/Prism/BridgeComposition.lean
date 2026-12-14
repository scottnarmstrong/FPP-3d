module

public import FPP3.Prism.GaussianBridge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Composition of normalized observations

The terminal innovation of two successive transitions is one
standard normal vector obtained by a coordinatewise rotation.
The identity holds for all inputs, including the endpoints s=0
and p=1 of the variance interval.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}

noncomputable def mixNormals (a b : ℝ) (x y : ι → ℝ) : ι → ℝ :=
  a • x + b • y

theorem mixNormals_preserving (ι : Type*) [Fintype ι] {a b : ℝ} (h : a^2 + b^2 = 1) :
    MeasurePreserving (Function.uncurry (mixNormals (ι := ι) a b))
      (normalPairLaw ι) (normalVector ι) :=
  (measurePreserving_fst (μ := normalVector ι) (ν := normalVector ι)).comp
    (normalPair_preserving (a := fun _ => a) (b := fun _ => b) (fun _ => h))

theorem innovation_factors {a b : ℝ} (hp : 0 < p) (h : s ≤ p) (hs : 0 ≤ s)
    (ha : √p * a = √(p-s)) (hb : √p * b = √s) : a^2 + b^2 = 1 := by
  have he := congrArg (fun x : ℝ => x^2) ha
  have hh := congrArg (fun x : ℝ => x^2) hb
  simp only [mul_pow,sq_sqrt hp.le,sq_sqrt (sub_nonneg.mpr h),sq_sqrt hs] at he hh
  exact mul_left_cancel₀ hp.ne' (by linarith only [he,hh])

theorem bridgeNoise_comp (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    {a b : ℝ} (hs' : s < 1) (ha : √p * a = √(p-s)) (hb : √p * b = √s)
    (w : WhiteNoiseConfig (Pt 2)) (x y : ι → ℝ) :
    bridgeNoise U C A s (bridgeNoise U C A (bridgeStep p s) w x) y =
      bridgeNoise U C A p w (mixNormals a b x y) := by
  rw [bridgeNoise_shift,bridgeNoise_shift,noiseVector_shift hU,noiseShift_add,bridgeNoise_shift]
  congr 1
  funext i
  simp only [Pi.add_apply,Pi.mul_apply,Pi.sub_apply,mixNormals,Pi.smul_apply,smul_eq_mul]
  by_cases hi : Pt.lon (C i) ≤ A
  · simp only [cutLeft,cutRight,hi,↓reduceIte,add_sub_cancel]
    obtain ⟨hl,hr⟩ := bridgeStep_factors (p := p) hs'
    linarith only [congrArg (fun t => t * noiseVector U w i) hl,
      congrArg (fun t => t * x i) hr,congrArg (fun t => t * x i) ha,congrArg (fun t => t * y i) hb]
  simp [cutLeft,cutRight,hi]

noncomputable def halfBridge (p : ℝ) : ℝ := bridgeStep p (p/2)

theorem halfBridge_bounds (hp : 0 ≤ p) (hp' : p ≤ 1) :
    0 ≤ halfBridge p ∧ halfBridge p ≤ 1 :=
  bridgeStep_bounds (by linarith) hp' (by linarith)

theorem halfMix_preserving (ι : Type*) [Fintype ι] :
    MeasurePreserving (Function.uncurry (mixNormals (ι := ι) (√(1/2)) (√(1/2))))
      (normalPairLaw ι) (normalVector ι) :=
  mixNormals_preserving ι (by rw [sq_sqrt (by norm_num)]; norm_num)

theorem halfBridge_comp (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (w : WhiteNoiseConfig (Pt 2)) (x y : ι → ℝ) :
    bridgeNoise U C A (p/2) (bridgeNoise U C A (halfBridge p) w x) y =
      bridgeNoise U C A p w (mixNormals (√(1/2)) (√(1/2)) x y) := by
  exact bridgeNoise_comp hU C A (by linarith) (by rw [← sqrt_mul hp]; congr 1; ring)
    (by rw [← sqrt_mul hp]; congr 1; ring) w x y

end FPP3
