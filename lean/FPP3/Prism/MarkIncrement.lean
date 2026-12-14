module

public import FPP3.Prism.BridgeMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variance of each finite mark increment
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

theorem weighted_square_difference {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {q F : Ω → ℝ} {a m : ℝ} (hq : UnitLikelihood q)
    (hi : Integrable (fun x => q x * F x) P) (hj : Integrable (fun x => q x * F x^2) P)
    (hm : (∫ x, q x ∂P) = m) (he : (∫ x, q x * F x ∂P) = m*a) :
    (∫ x, q x * (F x - a)^2 ∂P) = (∫ x, q x * F x^2 ∂P) - m*a^2 := by
  have hh (x) : q x * (F x - a)^2 = q x * F x^2 - (2*a*(q x * F x) - a^2*q x) := by ring
  simp_rw [hh]
  have hk : Integrable (fun x => 2*a*(q x * F x) - a^2*q x) P :=
    (hi.const_mul _).sub ((likelihood_integrable hq).const_mul _)
  rw [integral_sub hj hk,
    integral_sub (hi.const_mul _) ((likelihood_integrable hq).const_mul _),
    integral_const_mul,integral_const_mul,he,hm]
  ring

noncomputable def markIncrement (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ℝ) : ℝ :=
  ∫ w, (∫ x, bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) *
      (bridgeMark U C A s q F (bridgeNoise U C A (bridgeStep p s) w x) -
        bridgeMark U C A p q F w)^2 ∂normalVector ι) ∂μ

theorem markIncrement_slice (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (w : WhiteNoiseConfig (Pt 2)) :
    (∫ x, bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) *
      (bridgeMark U C A s q F (bridgeNoise U C A (bridgeStep p s) w x) -
        bridgeMark U C A p q F w)^2 ∂normalVector ι) =
    (∫ x, bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) *
      bridgeMark U C A s q F (bridgeNoise U C A (bridgeStep p s) w x)^2 ∂normalVector ι) -
      bridgeLikelihood U C A p q w * bridgeMark U C A p q F w^2 := by
  have hm := (measurable_bridgeNoise U C A (bridgeStep p s)).comp
    (measurable_prodMk_left (x := w))
  have hh := likelihood_preserving hm (bridgeLikelihood_unit U C A s hq)
  exact weighted_square_difference hh (bridgeMark_step_integrable U C A p s hq hf hL hb w)
    (likelihood_mul_integrable hh
      (bounded_square_integrable ((measurable_bridgeMark U C A s hq hf).comp hm)
        (fun x => bridgeMark_bound U C A s hq hf hL hb _)))
    (congrFun (bridgeLikelihood_tower hU C A hp h hs.le hs' hq) w)
    (bridgeMark_tower hU C A hp h hs hs' hq hf hb w)

theorem markIncrement_eq (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) :
    markIncrement μ U C A p s q F = meanMarkEnergy μ U C A s q F - meanMarkEnergy μ U C A p q F := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have ht := bridgeStep_bounds h hp' hs'
  have he := bridgeNoise_preserving hμ hU C A ht.1 ht.2
  have hi := integrable_mark_energy (μ := μ) U C A s hq hf hL hb
  have hk := (he.integrable_comp hi.aestronglyMeasurable).mpr hi
  have hm : Measurable (fun w => bridgeLikelihood U C A s q w * bridgeMark U C A s q F w^2) :=
    (bridgeLikelihood_unit U C A s hq).1.mul ((measurable_bridgeMark U C A s hq hf).pow_const _)
  have hh := preserving_integral_real he hm
  simp only [Function.comp_def,Function.uncurry] at hk hh
  unfold markIncrement meanMarkEnergy
  simp_rw [markIncrement_slice hU C A hp h hs hs' hq hf hL hb]
  rw [integral_sub hk.integral_prod_left (integrable_mark_energy U C A p hq hf hL hb),
    ← integral_prod _ hk,hh]

end FPP3
