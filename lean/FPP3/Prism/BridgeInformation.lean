module

public import FPP3.Prism.BridgeLikelihood
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Information increments along a Gaussian observation

The integral of the conditional information still missing at
remaining variance p equals the total information minus the
information of the noisy configuration. The same identity between
two successive stages follows by composition.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}

noncomputable def bridgeInformation (μ : Measure (WhiteNoiseConfig (Pt 2))) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) : ℝ :=
  atomInformation μ (bridgeLikelihood U C A p q)

noncomputable def innovationInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) : ℝ :=
  atomInformation (normalVector ι) (terminalLikelihood U C A p q w)

noncomputable def dyadicInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) :
    WhiteNoiseConfig (Pt 2) → ℝ :=
  innovationInformation U C A (halfBridge p) (bridgeLikelihood U C A (p/2) q)

theorem innovationInformation_nonneg (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) :
    0 ≤ innovationInformation U C A p q w :=
  atomInformation_nonneg (terminalLikelihood_unit U C A p hq w)

theorem integrable_innovationInformation [IsProbabilityMeasure μ] (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) :
    Integrable (innovationInformation U C A p q) μ :=
  integrable_slice_information
    (likelihood_preserving (measurable_bridgeNoise U C A p) hq)

theorem innovationInformation_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) :
    (∫ w, innovationInformation U C A p q w ∂μ) =
      atomInformation μ q - bridgeInformation μ U C A p q := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he := bridgeNoise_preserving hμ hU C A hp hp'
  have hh := atomInformation_chain (P := μ) (Q := normalVector ι)
    (likelihood_preserving he.measurable hq)
  rw [atomInformation_preserving he hq] at hh
  exact eq_sub_of_add_eq' hh.symm

theorem bridgeInformation_bounds (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) :
    0 ≤ bridgeInformation μ U C A p q ∧
      bridgeInformation μ U C A p q ≤ atomInformation μ q := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  refine ⟨atomInformation_nonneg (bridgeLikelihood_unit U C A p hq),sub_nonneg.mp ?_⟩
  rw [← innovationInformation_integral hμ hU C A hp hp' hq]
  exact integral_nonneg (innovationInformation_nonneg U C A p hq)

theorem dyadicInformation_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) :
    (∫ w, dyadicInformation U C A p q w ∂μ) =
      bridgeInformation μ U C A (p/2) q - bridgeInformation μ U C A p q := by
  have hh := halfBridge_bounds hp hp'
  rw [dyadicInformation,innovationInformation_integral hμ hU C A hh.1 hh.2
    (bridgeLikelihood_unit U C A (p/2) hq)]
  unfold bridgeInformation
  rw [halfBridge_likelihood hU C A hp hp' hq]

end FPP3
