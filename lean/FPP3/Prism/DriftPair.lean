module

public import FPP3.Prism.BridgeMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polarization of the drift against a bounded observable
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
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

noncomputable def driftPair (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ℝ) (i : ι) : ℝ :=
  ∫ w, bridgeLikelihood U C A p q w * (bridgeDrift U C A p q w i * bridgeMark U C A p q F w) ∂μ

theorem scalar_drift_integrable [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (i : ι) :
    Integrable (fun w => bridgeLikelihood U C A p q w * bridgeDrift U C A p q w i ^ 2) μ := by
  have hi := integrable_driftEnergy (μ := μ) hU C A hp hp' hq {i}
  unfold driftEnergy at hi
  simpa only [Finset.sum_singleton] using hi

theorem driftPair_square [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (i : ι) (a b : ℝ) :
    Integrable (fun w => bridgeLikelihood U C A p q w *
      (a * bridgeDrift U C A p q w i + b * bridgeMark U C A p q F w) ^ 2) μ ∧
    (∫ w, bridgeLikelihood U C A p q w *
      (a * bridgeDrift U C A p q w i + b * bridgeMark U C A p q F w) ^ 2 ∂μ) =
      a^2 * meanDriftEnergy μ U C A p q {i} + b^2 * meanMarkEnergy μ U C A p q F +
      (2*a*b) * driftPair μ U C A p q F i := by
  have hd : Measurable (fun w => bridgeDrift U C A p q w i) :=
    (measurable_pi_apply i).comp (measurable_bridgeDrift U C A p hq)
  simpa only [meanDriftEnergy,driftEnergy,Finset.sum_singleton,meanMarkEnergy,driftPair] using
    (weighted_pair_square (bridgeLikelihood_unit U C A p hq) hd
      (measurable_bridgeMark U C A p hq hf)
      (scalar_drift_integrable (μ := μ) hU C A hp hp' hq i)
      (integrable_mark_energy U C A p hq hf hL hb) a b)

theorem driftPair_nonneg (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (i : ι) (a b : ℝ) :
    0 ≤ a^2 * meanDriftEnergy μ U C A p q {i} + b^2 * meanMarkEnergy μ U C A p q F +
      (2*a*b) * driftPair μ U C A p q F i := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  rw [← (driftPair_square (μ := μ) hU C A hp hp' hq hf hL hb i a b).2]
  exact integral_nonneg fun w =>
    mul_nonneg ((bridgeLikelihood_unit U C A p hq).2 w).1 (sq_nonneg _)

theorem driftPair_mono (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (i : ι) (a b : ℝ) :
    a^2 * meanDriftEnergy μ U C A p q {i} + b^2 * meanMarkEnergy μ U C A p q F +
      (2*a*b) * driftPair μ U C A p q F i ≤
    a^2 * meanDriftEnergy μ U C A s q {i} + b^2 * meanMarkEnergy μ U C A s q F +
      (2*a*b) * driftPair μ U C A s q F i := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hj := driftPair_square (μ := μ) hU C A hp hp' hq hf hL hb i a b
  have hi := driftPair_square (μ := μ) hU C A hs hs'.le hq hf hL hb i a b
  have hd : Measurable (fun w => bridgeDrift U C A s q w i) :=
    (measurable_pi_apply i).comp (measurable_bridgeDrift U C A s hq)
  rw [← hj.2,← hi.2]
  exact bridge_square_mono hμ hU C A hp hp' h hs hs' hq
    ((measurable_const.mul hd).add (measurable_const.mul (measurable_bridgeMark U C A s hq hf)))
    hi.1 hj.1 (fun w => bridgePair_tower hU C A hp h hs hs' hq hf hL hb w i a b)

end FPP3
