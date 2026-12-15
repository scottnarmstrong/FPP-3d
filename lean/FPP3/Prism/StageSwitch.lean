module

public import FPP3.Prism.RemainderTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing coordinates between the coarse and intermediate experiments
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
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}

noncomputable def stageSwitch (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ) :=
  noiseObservation U (cutLeft C (bridgeStep p s) A) (cutRight C (bridgeStep p s) A)

theorem measurable_stageSwitch (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ) :
    Measurable (stageSwitch U C A p s) :=
  measurable_noiseObservation _ _ _

theorem stageSwitch_preserving (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1) :
    MeasurePreserving (stageSwitch U C A p s) (μ.prod (normalVector ι)) (μ.prod (normalVector ι)) := by
  obtain ⟨hl,hu⟩ := bridgeStep_bounds h hp' hs'
  exact noiseObservation_preserving hμ hU (cut_unit C hl hu A)

theorem stageSwitch_involution (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    stageSwitch U C A p s (stageSwitch U C A p s z) = z := by
  obtain ⟨hl,hu⟩ := bridgeStep_bounds h hp' hs'
  exact noiseObservation_involution hU (cut_unit C hl hu A) z

theorem stageSwitch_same (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    (stageSwitch U C A p p z).1 = z.1 := by
  change bridgeNoise U C A (bridgeStep p p) z.1 z.2 = z.1
  rw [show bridgeStep p p = 0 by simp [bridgeStep],bridgeNoise_zero]

theorem stageSwitch_likelihood (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1)
    (he : p*ρ = s) (hρ' : ρ < 1)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    normalAverage (fun _ => √(1-ρ)) (fun _ => √ρ)
      (terminalLikelihood U C A p q (stageSwitch U C A p s z).1) (stageSwitch U C A p s z).2 = bridgeLikelihood U C A s q z.1 := by
  rw [terminalLikelihood_projection hU C A hp hp' hρ',he]
  change bridgeLikelihood U C A s q (stageSwitch U C A p s (stageSwitch U C A p s z)).1 = _
  rw [stageSwitch_involution hU C A hp' h hs']

omit [Fintype ι] in
theorem stageSwitch_mix (hp : 0 < p) (he : p*ρ = s) (x y : ι → ℝ) :
    mixNormals (√(1-ρ)) (√(1-(1-ρ))) x y =
      mixNormals (√(p-s)/√p) (√s/√p) x y := by
  have ha : √p * √(1-ρ) = √(p-s) := by rw [← sqrt_mul hp.le,mul_sub,mul_one,he]
  have hb : √p * √(1-(1-ρ)) = √s := by rw [sub_sub_cancel,← sqrt_mul hp.le,he]
  rw [← ha,← hb,mul_div_cancel_left₀ _ (by positivity),mul_div_cancel_left₀ _ (by positivity)]

end FPP3
