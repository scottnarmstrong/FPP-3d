module

public import FPP3.Prism.JointObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mixed center with older coordinates kept at the coarse level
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

noncomputable def fineCenter (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s : ℝ)
    (w : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) : WhiteNoiseConfig (Pt 2) :=
  let y := noiseObservation U (cutLeft C (bridgeStep p s) A) (cutRight C (bridgeStep p s) A) w
  revealNoise U C (p-s) A B (observedCenter U C p A y.1) y.2

theorem revealNoise_nested (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A B : ℝ) (hp : 0 < p) (s : ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (x y : ι → ℝ) :
    revealNoise U C s A B (revealNoise U C (p-s) A B w x) y =
      revealNoise U C p A B w (mixNormals (√(p-s)/√p) (√s/√p) x y) := by
  unfold revealNoise
  rw [noiseShift_add]
  congr 1
  funext i
  have ha : √p * (√(p-s)/√p) = √(p-s) := mul_div_cancel₀ _ (by positivity)
  have hb : √p * (√s/√p) = √s := mul_div_cancel₀ _ (by positivity)
  simp only [Pi.mul_apply,Pi.add_apply,cutIncrement,Pi.sub_apply,mixNormals,
    Pi.smul_apply,smul_eq_mul,cutRight]
  split_ifs <;> linarith only [congrArg (fun t => t * x i) ha,congrArg (fun t => t * y i) hb]

theorem fineCenter_reveal (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 < p) (hp' : p ≤ 1) (hB : B ≤ A)
    (s : ℝ) (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ)))) :
    revealNoise U C s A B (fineCenter U C A B p s (liftedState U C A s z)) (liftedInnovation U C A s z) =
      cutCenter U C p B (coarseObservation U C A p s z) := by
  let v := jointReference U C A p s z
  have hh : noiseObservation U (cutLeft C p A) (cutRight C p A) (coarseObservation U C A p s z) = v :=
    noiseObservation_involution hU (cut_unit C hp.le hp' A) v
  have he : cutCenter U C p A (coarseObservation U C A p s z) =
      observedCenter U C p A v.1 := by rw [cutCenter_observed hU C hp.le hp' A,hh]
  have hi : cutInnovation U C p A (coarseObservation U C A p s z) = v.2 := congrArg Prod.snd hh
  rw [← cutCenter_reveal U C p hB,he,hi]
  exact revealNoise_nested U C A B hp s _ _ _

theorem revealNoise_shift_supported (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B s : ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ)
    {v : ι → ℝ}
    (hv : ∀ i, v i ≠ 0 → B < Pt.lon (C i) ∧ Pt.lon (C i) ≤ A) :
    revealNoise U C s A B w (x+v) = noiseShift U (revealNoise U C s A B w x) (√s • v) := by
  unfold revealNoise
  rw [noiseShift_add,mul_add]
  have he : cutIncrement C s A B * v = √s • v := by
    funext i
    by_cases h : v i = 0
    · simp [h]
    rw [Pi.mul_apply,cutIncrement_on (hv i h).1 (hv i h).2,Pi.smul_apply,smul_eq_mul]
  rw [he]

end FPP3
