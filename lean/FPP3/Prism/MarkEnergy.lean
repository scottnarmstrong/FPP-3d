module

public import FPP3.Prism.BridgeSquare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Square energy of a bounded conditional mean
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

noncomputable def meanMarkEnergy (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ℝ) : ℝ :=
  ∫ w, bridgeLikelihood U C A p q w * bridgeMark U C A p q F w ^ 2 ∂μ

theorem bounded_square_integrable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F : Ω → ℝ}
    (hf : Measurable F) (hb : ∀ w, |F w| ≤ L) :
    Integrable (fun w => F w^2) P := by
  refine Integrable.of_bound (hf.pow_const _).aestronglyMeasurable (L^2) (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _),← sq_abs]
  exact pow_le_pow_left₀ (abs_nonneg _) (hb w) 2

theorem integrable_mark_energy [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) :
    Integrable (fun w => bridgeLikelihood U C A p q w * bridgeMark U C A p q F w^2) μ :=
  likelihood_mul_integrable (bridgeLikelihood_unit U C A p hq)
    (bounded_square_integrable (measurable_bridgeMark U C A p hq hf)
      (bridgeMark_bound U C A p hq hf hL hb))

theorem meanMarkEnergy_le (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) :
    meanMarkEnergy μ U C A p q F ≤ ∫ w, q w * F w^2 ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  exact bridge_square_le hμ hU C A hp.le hp' hq hf
    (likelihood_mul_integrable hq (bounded_square_integrable hf hb))
    (integrable_mark_energy U C A p hq hf hL hb)
    (fun w => (bridgeMark_weight U C A p hq F w).symm)

theorem meanMarkEnergy_mono (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) :
    meanMarkEnergy μ U C A p q F ≤ meanMarkEnergy μ U C A s q F := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  exact bridge_square_mono hμ hU C A hp hp' h hs hs' hq (measurable_bridgeMark U C A s hq hf)
    (integrable_mark_energy U C A s hq hf hL hb) (integrable_mark_energy U C A p hq hf hL hb)
    (bridgeMark_tower hU C A hp h hs hs' hq hf hb)

end FPP3
