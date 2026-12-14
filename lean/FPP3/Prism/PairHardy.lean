module

public import FPP3.Prism.DiscreteHardy
public import FPP3.Prism.DriftPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A dyadic bound uniform in the exposed times
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

theorem driftPair_hardy (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (i : ι) {t : ℝ} (ht : 0 ≤ t) (K : ℕ) :
    (∑ k ∈ Finset.range K, 2*t*√(p*exposureVariance k) *
      |driftPair μ U C A (p*exposureVariance k) q F i|) ≤
      4 * (∑ k ∈ Finset.range K, (p*exposureVariance k) *
        meanDriftEnergy μ U C A (p*exposureVariance k) q {i}) + 4*(t^2*(∫ w, q w * F w^2 ∂μ)) := by
  let B := fun k => meanMarkEnergy μ U C A (p*exposureVariance k) q F
  have hh (k : ℕ) : 0 < p*exposureVariance k ∧ p*exposureVariance k ≤ 1 :=
    ⟨by unfold exposureVariance; positivity,(scaledVariance_bounds hp.le hp' k).2⟩
  refine discrete_hardy (b := B) (integral_nonneg (fun w => mul_nonneg (hq.2 w).1 (sq_nonneg _)))
    (fun k => meanMarkEnergy_le hμ hU C A (hh k).1 (hh k).2 hq hf hL hb)
    (fun k => meanDriftEnergy_nonneg μ U C A _ hq {i}) (fun k => (hh k).1.le)
    (fun k => (scaledVariance_step p k).symm)
    (driftPair_nonneg hμ hU C A (hh 0).1 (hh 0).2 hq hf hL hb i) ?_ ht K
  intro k
  have hs : p*exposureVariance (k+1) ≤ p*exposureVariance k := by
    rw [← scaledVariance_step]
    linarith only [(hh k).1]
  have hs' : p*exposureVariance (k+1) < 1 := by
    rw [← scaledVariance_step]
    linarith only [(hh k).2]
  exact driftPair_mono hμ hU C A (hh k).1 (hh k).2 hs (hh (k+1)).1 hs' hq hf hL hb i

theorem scalar_drift_sum [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (J : Finset ι) :
    (∑ i ∈ J, meanDriftEnergy μ U C A p q {i}) = meanDriftEnergy μ U C A p q J := by
  unfold meanDriftEnergy
  simp only [driftEnergy,Finset.sum_singleton,Finset.mul_sum]
  exact (integral_finsetSum J (fun i _ =>
    scalar_drift_integrable hU C A hp hp' hq i)).symm

theorem meanDriftEnergy_mono (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q) (J : Finset ι) :
    meanDriftEnergy μ U C A p q J ≤ meanDriftEnergy μ U C A s q J := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  rw [← scalar_drift_sum hU C A hp hp' hq,← scalar_drift_sum hU C A hs hs'.le hq]
  refine Finset.sum_le_sum fun i _ => ?_
  have hd : Measurable (fun w => bridgeDrift U C A s q w i) :=
    (measurable_pi_apply i).comp (measurable_bridgeDrift U C A s hq)
  simp only [meanDriftEnergy,driftEnergy,Finset.sum_singleton]
  exact bridge_square_mono hμ hU C A hp hp' h hs hs' hq hd
    (scalar_drift_integrable hU C A hs hs'.le hq i) (scalar_drift_integrable hU C A hp hp' hq i)
    (fun w => (bridgeDrift_tower hU C A hp h hs hs' hq w i).2)

end FPP3
