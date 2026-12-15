module

public import FPP3.Prism.BridgeStripDensity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The weighted innovation estimate on the white-noise bridge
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
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {i : ι} {α : ℝ} {ν : WhiteNoiseConfig (Pt 2)} {V : Finset ι}
    {z : ι → ℝ}
variable {K : ℝ} {Y Z : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}


theorem bridge_linear (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1/2)
    (hq : UnitLikelihood q) (hτ : 0 < τ)
    (hy : BoundedTest (Function.uncurry Y))
    (ht : ∀ ν, StripTranslation V (observationDirection (bridgeScale p))
      (fun z => Y (bridgeNoise U C A 1 ν z)))
    (hz : BoundedTest (Function.uncurry Z))
    (hd : ∀ w, DependsOn (Z w) (↑V : Set ι)ᶜ)
    (hk : ∀ w, blockEnergy V (fun y => Y w y - Z w y) ≤ K) :
    |(∫ w, bridgeLikelihood U C A p q w * blockLossPair V τ (fun w y => Y w y - Z w y) w ∂μ)| ≤
      2/τ^2 * linearCharge K (bridgeScale p^2 * (∫ w, q w ∂μ))
        (p * meanDriftEnergy μ U C A p q V)
        (∫ w, bridgeLikelihood U C A p q w * blockSecondMoment V (fun w y => Y w y - Z w y) w ∂μ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hp₁ : p < 1 := by linarith only [hp']
  have hm := bridgeLikelihood_unit U C A p hq
  have he (w) := bridgeDrift_scaled_energy U C A hp.le q V w
  have hr : Measurable (fun w => bridgeLikelihood U C A p q w * stripNormSq V (fun i => √p * bridgeDrift U C A p q w i)) := by
    simp_rw [he]
    exact (measurable_driftEnergy U C A p hq V).const_mul _
  have hi : Integrable (fun w => bridgeLikelihood U C A p q w * stripNormSq V (fun i => √p * bridgeDrift U C A p q w i)) μ := by
    simp_rw [he]
    exact (integrable_driftEnergy hU C A hp hp₁.le hq V).const_mul _
  have hh := gaussian_linear (V := (fun w i => √p * bridgeDrift U C A p q w i))
    (dm := fun w => normalFirst (terminalLikelihood U C A p q w)) hτ
    (bridgeNoise_preserving hμ hU C A zero_le_one le_rfl) (boundedTest_likelihood hm)
    (fun w => (hm.2 w).1) (fun ν => stripDensity_bridgeLikelihood hU C A hp₁ hq ν V)
    (fun w i _ => bridgeDrift_scaled U C A hp hq w i) hr hi hy ht hz hd hk
  simp_rw [bridgeLikelihood_mass hμ hU C A hp.le hp₁.le hq,he,integral_const_mul] at hh
  exact hh

end FPP3
