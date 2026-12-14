module

public import FPP3.Prism.SlopeComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two-level Gaussian experiment in the original coordinates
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

theorem liftedPair_preserving (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    MeasurePreserving (fun z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ))) => (liftedState U C A s z,liftedInnovation U C A s z))
      (μ.prod (normalPairLaw ι)) ((μ.prod (normalVector ι)).prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let N := normalVector ι
  have hh := measurePreserving_prodAssoc μ N N
  have he := ((MeasurePreserving.id μ).prod
    (Measure.measurePreserving_swap (μ := N) (ν := N))).comp hh
  have hj := (noiseObservation_preserving hμ hU (cut_unit C hs hs' A)).prod
    (MeasurePreserving.id N)
  exact (MeasurePreserving.symm _ hh).comp (he.comp (hj.comp (MeasurePreserving.symm _ hh)))

noncomputable def jointReference (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ)
    (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ)))) : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :=
  let w := noiseObservation U (cutLeft C (bridgeStep p s) A) (cutRight C (bridgeStep p s) A) (liftedState U C A s z)
  (w.1,mixNormals (√(p-s)/√p) (√s/√p) w.2 (liftedInnovation U C A s z))

noncomputable def coarseObservation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ)
    (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ)))) : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :=
  noiseObservation U (cutLeft C p A) (cutRight C p A) (jointReference U C A p s z)

theorem jointReference_preserving (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hs : 0 ≤ s) (h : s ≤ p) (hs' : s < 1) :
    MeasurePreserving (jointReference U C A p s) (μ.prod (normalPairLaw ι)) (μ.prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let N := normalVector ι
  have hh := measurePreserving_prodAssoc μ N N
  have ht := bridgeStep_bounds h hp' hs'
  have he := (noiseObservation_preserving hμ hU (cut_unit C ht.1 ht.2 A)).prod
    (MeasurePreserving.id N)
  have hc := innovation_factors hp h hs
    (show √p * (√(p-s)/√p) = √(p-s) from mul_div_cancel₀ _ (by positivity))
    (show √p * (√s/√p) = √s from mul_div_cancel₀ _ (by positivity))
  exact ((MeasurePreserving.id μ).prod (mixNormals_preserving ι hc)).comp
    (hh.comp (he.comp (liftedPair_preserving hμ hU C A hs hs'.le)))

theorem coarseObservation_preserving (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hs : 0 ≤ s) (h : s ≤ p) (hs' : s < 1) :
    MeasurePreserving (coarseObservation U C A p s) (μ.prod (normalPairLaw ι)) (μ.prod (normalVector ι)) :=
  (noiseObservation_preserving hμ hU (cut_unit C hp.le hp' A)).comp
    (jointReference_preserving hμ hU C A hp hp' hs h hs')

theorem coarseObservation_original (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hs : 0 ≤ s) (h : s ≤ p) (hs' : s < 1) (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ)))) :
    (coarseObservation U C A p s z).1 = z.1 := by
  have ht := bridgeStep_bounds h hp' hs'
  let w := liftedState U C A s z
  let y := noiseObservation U (cutLeft C (bridgeStep p s) A) (cutRight C (bridgeStep p s) A) w
  change bridgeNoise U C A p y.1 (mixNormals (√(p-s)/√p) (√s/√p) y.2 (liftedInnovation U C A s z)) = z.1
  rw [← bridgeNoise_comp hU C A hs'
    (show √p * (√(p-s)/√p) = √(p-s) from mul_div_cancel₀ _ (by positivity))
    (show √p * (√s/√p) = √s from mul_div_cancel₀ _ (by positivity))]
  have hh : bridgeNoise U C A (bridgeStep p s) y.1 y.2 = w.1 :=
    bridgeNoise_reconstruct hU C A ht.1 ht.2 w
  rw [hh]
  exact bridgeNoise_reconstruct hU C A hs hs'.le (z.1,z.2.1)

end FPP3
