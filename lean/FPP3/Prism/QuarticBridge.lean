module

public import FPP3.Prism.ProfileValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Four powers of the common parameter in the Gaussian bridge
-/

public section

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

theorem quartic_variance (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1) :
    0 < τ^4*p ∧ τ^4*p ≤ p ∧ τ^4*p < 1 := by
  have hh := pow_lt_one₀ hτ.1.le hτ.2 (by decide : 4 ≠ 0)
  have he := mul_lt_of_lt_one_left hp hh
  exact ⟨mul_pos (pow_pos hτ.1 _) hp,he.le,he.trans_le hp'⟩

theorem quartic_factors (hp : 0 ≤ p) (τ : ℝ) :
    √p * √(1-τ^4) = √(p-τ^4*p) ∧ √p * √(1-(1-τ^4)) = √(τ^4*p) := by
  rw [← sqrt_mul hp,← sqrt_mul hp]
  exact ⟨congrArg sqrt (by ring),congrArg sqrt (by ring)⟩

omit [Fintype ι] in
theorem quartic_mix (hp : 0 < p) (τ : ℝ) (x y : ι → ℝ) :
    mixNormals (√(1-τ^4)) (√(1-(1-τ^4))) x y =
      mixNormals (√(p-τ^4*p)/√p) (√(τ^4*p)/√p) x y := by
  obtain ⟨ha,hb⟩ := quartic_factors hp.le τ
  rw [← ha,← hb,mul_div_cancel_left₀ _ (by positivity),mul_div_cancel_left₀ _ (by positivity)]

theorem quartic_observation_preserving (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1) :
    MeasurePreserving (noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) (μ.prod (normalVector ι)) (μ.prod (normalVector ι)) := by
  have hs := quartic_variance hp hp' hτ
  have h := bridgeStep_bounds hs.2.1 hp' hs.2.2
  exact noiseObservation_preserving hμ hU (cut_unit C h.1 h.2 A)

theorem quartic_likelihood (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    normalSlice (1-τ^4) (terminalLikelihood U C A p q ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).1) ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).2 = terminalLikelihood U C A (τ^4*p) q z.1 := by
  have hs := quartic_variance hp hp' hτ
  have h := bridgeStep_bounds hs.2.1 hp' hs.2.2
  obtain ⟨ha,hb⟩ := quartic_factors hp.le τ
  have he : bridgeNoise U C A (bridgeStep p (τ^4*p)) (noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A) z).1
      (noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A) z).2 = z.1 :=
    bridgeNoise_reconstruct hU C A h.1 h.2 z
  funext x
  rw [normalSlice,terminalLikelihood,← bridgeNoise_comp hU C A hs.2.2 ha hb,he]
  rfl

end FPP3
