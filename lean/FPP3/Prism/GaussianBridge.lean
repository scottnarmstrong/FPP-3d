module

public import FPP3.Prism.ActualInnovation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite Gaussian bridge steps

The state is a normalized noisy configuration. Its law at every
stage is the white-noise law, before conditioning on the record.
When the remaining variance drops from p to s, the correlation
between normalized states is the square root of (1-p)/(1-s).
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}

noncomputable def bridgeNoise (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (w : WhiteNoiseConfig (Pt 2)) (y : ι → ℝ) :
    WhiteNoiseConfig (Pt 2) :=
  (noiseObservation U (cutLeft C p A) (cutRight C p A) (w,y)).1

noncomputable def bridgeStep (p s : ℝ) : ℝ := (p-s)/(1-s)

theorem measurable_bridgeNoise (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) :
    Measurable (Function.uncurry (bridgeNoise U C A p)) :=
  (measurable_noiseObservation U (cutLeft C p A) (cutRight C p A)).fst

theorem bridgeNoise_preserving (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) :
    MeasurePreserving (Function.uncurry (bridgeNoise U C A p)) (μ.prod (normalVector ι)) μ :=
  (measurePreserving_fst (μ := μ) (ν := normalVector ι)).comp
    (noiseObservation_preserving hμ hU (cut_unit C hp hp' A))

theorem bridgeNoise_shift (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (w : WhiteNoiseConfig (Pt 2)) (y : ι → ℝ) :
    bridgeNoise U C A p w y =
      noiseShift U w (cutLeft C p A * noiseVector U w + cutRight C p A * y - noiseVector U w) :=
  noiseObservation_shift U _ _ _ _

theorem bridgeNoise_zero (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A : ℝ) (w : WhiteNoiseConfig (Pt 2)) (y : ι → ℝ) :
    bridgeNoise U C A 0 w y = w := by
  have he : cutLeft C 0 A = 1 := by funext i; simp [cutLeft]
  have hh : cutRight C 0 A = 0 := by funext i; simp [cutRight]
  rw [bridgeNoise_shift,he,hh]
  simp [noiseShift]

theorem bridgeNoise_reconstruct (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    bridgeNoise U C A p (bridgeNoise U C A p z.1 z.2) (cutInnovation U C p A z) = z.1 :=
  congrArg Prod.fst (noiseObservation_involution hU (cut_unit C hp hp' A) z)

theorem bridgeStep_bounds (h : s ≤ p) (hp : p ≤ 1) (hs' : s < 1) :
    0 ≤ bridgeStep p s ∧ bridgeStep p s ≤ 1 := by
  have hu := sub_pos.mpr hs'
  exact ⟨div_nonneg (sub_nonneg.mpr h) hu.le,(div_le_one hu).mpr (sub_le_sub_right hp s)⟩

theorem bridgeStep_factors (hs' : s < 1) :
    √(1-s) * √(1-bridgeStep p s) = √(1-p) ∧
    √(1-s) * √(bridgeStep p s) = √(p-s) := by
  have hu := sub_pos.mpr hs'
  have he : (1-s) * bridgeStep p s = p-s := mul_div_cancel₀ _ hu.ne'
  rw [← sqrt_mul hu.le,← sqrt_mul hu.le,he,mul_sub,mul_one,he]
  simp only [sub_sub_sub_cancel_right,and_self]

end FPP3
