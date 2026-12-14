module

public import FPP3.Prism.BridgeMark
public import FPP3.Prism.SampledDrift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Square monotonicity under Gaussian exposure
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

theorem bridge_square_le (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hg : Measurable G)
    (hi : Integrable (fun w => q w * G w^2) μ)
    (hj : Integrable (fun w => bridgeLikelihood U C A p q w * F w^2) μ)
    (h : ∀ w, (∫ x, q (bridgeNoise U C A p w x) * G (bridgeNoise U C A p w x)
      ∂normalVector ι) = bridgeLikelihood U C A p q w * F w) :
    (∫ w, bridgeLikelihood U C A p q w * F w^2 ∂μ) ≤ ∫ w, q w * G w^2 ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he := bridgeNoise_preserving hμ hU C A hp hp'
  have hk := (he.integrable_comp hi.aestronglyMeasurable).mpr hi
  have hm : Measurable (fun w => q w * G w^2) := hq.1.mul (hg.pow_const _)
  have hh := preserving_integral_real he hm
  simp only [Function.comp_def,Function.uncurry] at hk hh
  rw [← hh,integral_prod _ hk]
  refine integral_mono_ae hj hk.integral_prod_left ?_
  filter_upwards [hk.prod_right_ae] with w hw
  exact weighted_square_le (terminalLikelihood_unit U C A p hq w)
    (hg.comp ((measurable_bridgeNoise U C A p).comp (measurable_prodMk_left (x := w)))) hw (h w)

theorem bridge_square_mono (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hg : Measurable G)
    (hi : Integrable (fun w => bridgeLikelihood U C A s q w * G w^2) μ)
    (hj : Integrable (fun w => bridgeLikelihood U C A p q w * F w^2) μ)
    (he : ∀ w, (∫ x, bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) *
      G (bridgeNoise U C A (bridgeStep p s) w x) ∂normalVector ι) =
      bridgeLikelihood U C A p q w * F w) :
    (∫ w, bridgeLikelihood U C A p q w * F w^2 ∂μ) ≤
      ∫ w, bridgeLikelihood U C A s q w * G w^2 ∂μ := by
  have ht := bridgeStep_bounds h hp' hs'
  have hh := bridgeLikelihood_tower hU C A hp h hs.le hs' hq
  rw [← hh] at he hj ⊢
  exact bridge_square_le hμ hU C A ht.1 ht.2 (bridgeLikelihood_unit U C A s hq) hg hi hj he

end FPP3
