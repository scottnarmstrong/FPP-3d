module

public import FPP3.Prism.GaussianLinear
public import FPP3.Prism.BridgeComposition
public import FPP3.Prism.FineCenter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Transferring an observed coordinate shift into a fresh innovation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {i : ι} {α : ℝ} {ν : WhiteNoiseConfig (Pt 2)} {V : Finset ι}
    {z : ι → ℝ}


noncomputable def bridgeScale (p : ℝ) : ℝ := √p / √(1-p)

theorem bridgeScale_mul (hp : p < 1) : √(1-p)*bridgeScale p = √p := by
  rw [bridgeScale,mul_div_cancel₀ _ (sqrt_pos.mpr (sub_pos.mpr hp)).ne']

theorem bridgeScale_sq (hp : 0 ≤ p) (hp' : p ≤ 1/2) : bridgeScale p^2 ≤ 2*p := by
  have hh : 0 < 1-p := by linarith only [hp']
  rw [bridgeScale,div_pow,sq_sqrt hp,sq_sqrt hh.le]
  refine (div_le_iff₀ hh).mpr ?_
  nlinarith only [mul_le_mul_of_nonneg_left hp' hp]

theorem bridgeNoise_full (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ) (hp : p < 1)
    (ν : WhiteNoiseConfig (Pt 2)) (z x : ι → ℝ) :
    bridgeNoise U C A p (bridgeNoise U C A 1 ν z) x =
      bridgeNoise U C A 1 ν (mixNormals (√(1-p)) (√p) z x) := by
  have he : bridgeStep 1 p = 1 := div_self (sub_pos.mpr hp).ne'
  have hh := bridgeNoise_comp (p := 1) (a := √(1-p)) (b := √p) hU C A hp
    (by simp) (by simp) ν z x
  rwa [he] at hh

theorem bridgeNoise_direction (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ) (hp : p < 1)
    (ν : WhiteNoiseConfig (Pt 2)) (i : ι) (h : ℝ) (z x : ι → ℝ) :
    bridgeNoise U C A p (bridgeNoise U C A 1 ν (observationDirection (bridgeScale p) i h z)) x =
      bridgeNoise U C A p (bridgeNoise U C A 1 ν z) (x + h • Pi.basisFun ℝ ι i) := by
  rw [bridgeNoise_full hU C A hp,bridgeNoise_full hU C A hp]
  congr 1
  funext j
  simp only [mixNormals,observationDirection,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  have hh := bridgeScale_mul hp
  linear_combination (h * Pi.basisFun ℝ ι i j) * hh

theorem observedCenter_direction (hU : OrthoTests U) (hp : p < 1)
    (hi : Pt.lon (C i) ≤ A) (ν : WhiteNoiseConfig (Pt 2)) (h : ℝ) (z : ι → ℝ) :
    observedCenter U C p A (bridgeNoise U C A 1 ν (observationDirection (bridgeScale p) i h z)) =
      noiseShift U (observedCenter U C p A (bridgeNoise U C A 1 ν z))
        (√p • (h • Pi.basisFun ℝ ι i)) := by
  classical
  change bridgeNoise U C A p _ 0 = noiseShift U (bridgeNoise U C A p _ 0) _
  rw [bridgeNoise_direction hU C A hp,bridgeNoise_shift U C A p,bridgeNoise_shift U C A p,
    noiseShift_add]
  congr 1
  funext j
  by_cases hj : j = i
  · subst j
    simp [cutRight,hi]
    ring
  simp [Pi.basisFun_apply,hj]

end FPP3
