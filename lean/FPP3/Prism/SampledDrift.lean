module

public import FPP3.Prism.DriftEnergy
public import FPP3.Prism.InformationSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sampled drift energy on dyadic levels

Each half step costs the increment of the entropy of the visible
likelihood. The sum is bounded by the terminal information of the
record atom independently of the starting variance.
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

theorem integrable_driftEnergy [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (J : Finset ι) :
    Integrable (driftEnergy U C A p q J) μ := by
  have hi : Integrable (dyadicInformation U C A p q) μ :=
    integrable_innovationInformation U C A _ (bridgeLikelihood_unit U C A _ hq)
  refine ((hi.const_mul 4).div_const p).mono'
    (measurable_driftEnergy U C A p hq J).aestronglyMeasurable (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (driftEnergy_nonneg U C A p hq J w)]
  exact (le_div_iff₀' hp).mpr (driftEnergy_le hU C A hp hp' hq J w)

noncomputable def meanDriftEnergy (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (J : Finset ι) : ℝ :=
  ∫ w, driftEnergy U C A p q J w ∂μ

theorem meanDriftEnergy_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (A p : ℝ) (hq : UnitLikelihood q) (J : Finset ι) :
    0 ≤ meanDriftEnergy μ U C A p q J :=
  integral_nonneg (driftEnergy_nonneg U C A p hq J)

theorem meanDriftEnergy_le (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (J : Finset ι) :
    p * meanDriftEnergy μ U C A p q J ≤
      4 * (bridgeInformation μ U C A (p/2) q - bridgeInformation μ U C A p q) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hi : Integrable (dyadicInformation U C A p q) μ :=
    integrable_innovationInformation U C A _ (bridgeLikelihood_unit U C A _ hq)
  rw [← dyadicInformation_integral hμ hU C A hp.le hp' hq,meanDriftEnergy,
    ← integral_const_mul,← integral_const_mul]
  exact integral_mono ((integrable_driftEnergy hU C A hp hp' hq J).const_mul _) (hi.const_mul _)
    (driftEnergy_le hU C A hp hp' hq J)

theorem sampled_drift_energy (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (K : ℕ) (J : ℕ → Finset ι) :
    (∑ k ∈ Finset.range K, (p*exposureVariance k) *
      meanDriftEnergy μ U C A (p*exposureVariance k) q (J k)) ≤
      4 * atomInformation μ q := by
  let H := fun k => bridgeInformation μ U C A (p*exposureVariance k) q
  have hh (k : ℕ) : 0 ≤ H k ∧ H k ≤ atomInformation μ q := by
    obtain ⟨hl,hu⟩ := scaledVariance_bounds hp.le hp' k
    exact bridgeInformation_bounds hμ hU C A hl hu hq
  have he (k : ℕ) (_ : k ∈ Finset.range K) :
      p*exposureVariance k * meanDriftEnergy μ U C A (p*exposureVariance k) q (J k) ≤
        4 * (H (k+1) - H k) := by
    have hk : 0 < p*exposureVariance k := by unfold exposureVariance; positivity
    unfold H
    rw [← scaledVariance_step]
    exact meanDriftEnergy_le hμ hU C A hk (scaledVariance_bounds hp.le hp' k).2 hq (J k)
  refine (Finset.sum_le_sum he).trans ?_
  rw [← Finset.mul_sum,Finset.sum_range_sub]
  linarith only [(hh K).2,(hh 0).1]

end FPP3
