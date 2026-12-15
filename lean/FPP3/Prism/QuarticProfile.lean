module

public import FPP3.Prism.QuarticBridge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two first coefficients in a cone correlation derivative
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

theorem quartic_profile (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B : ℝ)
    (hp : 0 < p) (τ r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    normalSlice (1-τ^4) (profileValue U C A B p r f σ Q δ W c u t d ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).1) ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).2 = (fun x => (1/√(p*r))*finePrice U C A B p (τ^4*p) f σ Q δ W c u t d z x) := by
  funext x
  rw [normalSlice,quartic_mix hp,profileValue,referencePrice,← revealNoise_nested U C A B hp]
  rfl

theorem normalFirst_scale (F : (ι → ℝ) → ℝ) (r : ℝ) (i : ι) :
    normalFirst (fun x => r*F x) i = r * normalFirst F i := by
  simp only [normalFirst,mul_assoc,integral_const_mul]

theorem quartic_score (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1) (hq : UnitLikelihood q)
    (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) (i : ι) :
    normalFirst (normalSlice (1-τ^4) (terminalLikelihood U C A p q ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).1) ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).2) i =
      √(τ^4*p) * (bridgeLikelihood U C A (τ^4*p) q z.1 * bridgeDrift U C A (τ^4*p) q z.1 i) := by
  have hs := (quartic_variance hp hp' hτ).1
  rw [quartic_likelihood hU C A hp hp' hτ,bridgeDrift_weight U C A _ hq,bridgeScore,
    mul_div_cancel₀ _ (by positivity)]

theorem quartic_first_pair (hU : OrthoTests U) (C : ι → Pt 2) (A B : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1) (hq : UnitLikelihood q)
    (r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) (i : ι) :
    normalFirst (normalSlice (1-τ^4) (terminalLikelihood U C A p q ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).1) ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).2) i * normalFirst (normalSlice (1-τ^4) (profileValue U C A B p r f σ Q δ W c u t d ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).1) ((noiseObservation U (cutLeft C (bridgeStep p (τ^4*p)) A) (cutRight C (bridgeStep p (τ^4*p)) A)) z).2) i =
      (√(τ^4*p)/√(p*r)) * (bridgeLikelihood U C A (τ^4*p) q z.1 * bridgeDrift U C A (τ^4*p) q z.1 i * normalFirst (finePrice U C A B p (τ^4*p) f σ Q δ W c u t d z) i) := by
  rw [quartic_score hU C A hp hp' hτ hq,quartic_profile U C A B hp,normalFirst_scale]
  ring

end FPP3
