module

public import FPP3.Prism.MaskedSlope
public import FPP3.Prism.StageSwitch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reversibility of the squared difference across an observation step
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
variable {F G : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

theorem stageSwitch_square (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hg : Measurable G) (hb : ∀ w, |F w| ≤ L) (hc : ∀ w, |G w| ≤ L) :
    (∫ w, ∫ y, q w * (F w - G (bridgeNoise U C A (bridgeStep p s) w y))^2 ∂normalVector ι ∂μ) =
      ∫ w, ∫ y, q (bridgeNoise U C A (bridgeStep p s) w y) *
        (F (bridgeNoise U C A (bridgeStep p s) w y) - G w)^2 ∂normalVector ι ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let T := stageSwitch U C A p s
  let R (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) := q z.1 * (F z.1 - G (T z).1)^2
  have ht := stageSwitch_preserving hμ hU C A hp' h hs'
  have hm : Measurable (fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => F z.1 - G (T z).1) :=
    (hf.comp measurable_fst).sub (hg.comp (measurable_fst.comp ht.measurable))
  have hr : Measurable R := (hq.1.comp measurable_fst).mul (hm.pow_const _)
  have hi : Integrable R (μ.prod (normalVector ι)) :=
    likelihood_mul_integrable (likelihood_preserving measurable_fst hq)
      (bounded_square_integrable hm (L := L+L)
        (fun z => (abs_sub _ _).trans (add_le_add (hb _) (hc _))))
  have he := preserving_integral_real ht hr
  have hi' := (ht.integrable_comp hr.aestronglyMeasurable).mpr hi
  simp only [Function.comp_def] at hi'
  rw [integral_prod _ hi',integral_prod _ hi] at he
  simp only [R,T,stageSwitch_involution hU C A hp' h hs'] at he
  exact he.symm

theorem markIncrement_reverse (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) :
    (∫ w, ∫ y, bridgeLikelihood U C A s q w *
      (bridgeMark U C A s q F w - bridgeMark U C A p q F
        (bridgeNoise U C A (bridgeStep p s) w y))^2 ∂normalVector ι ∂μ) =
      markIncrement μ U C A p s q F :=
  stageSwitch_square hμ hU C A hp' h hs' (bridgeLikelihood_unit U C A s hq)
    (measurable_bridgeMark U C A s hq hf) (measurable_bridgeMark U C A p hq hf)
    (bridgeMark_bound U C A s hq hf hL hb) (bridgeMark_bound U C A p hq hf hL hb)

end FPP3
