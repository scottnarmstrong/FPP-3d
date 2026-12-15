module

public import FPP3.Prism.StageSwitch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging at the intermediate observation against the selected law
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
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {H K G X : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) → ℝ} {Y : WhiteNoiseConfig (Pt 2) → ℝ}
    {L : ℝ}

noncomputable def stageWeight (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) : ℝ :=
  bridgeLikelihood U C A s q (stageSwitch U C A p s z).1

theorem stageWeight_unit (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ) (hq : UnitLikelihood q) :
    UnitLikelihood (stageWeight U C A p s q) :=
  likelihood_preserving (measurable_stageSwitch U C A p s).fst (bridgeLikelihood_unit U C A s hq)

theorem stageWeight_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp' : p ≤ 1) (h : s ≤ p) (hs' : s < 1)
    (hq : UnitLikelihood q) (hH : Measurable H) :
    (∫ z, stageWeight U C A p s q z * H (stageSwitch U C A p s z) ∂(μ.prod (normalVector ι))) =
      ∫ z, bridgeLikelihood U C A s q z.1 * H z ∂(μ.prod (normalVector ι)) :=
  preserving_integral_real (stageSwitch_preserving hμ hU C A hp' h hs')
    (((bridgeLikelihood_unit U C A s hq).1.comp measurable_fst).mul hH)

theorem stageWeight_initial (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) :
    (∫ x, stageWeight U C A p s q (w,x) ∂normalVector ι) = bridgeLikelihood U C A p q w :=
  congrFun (bridgeLikelihood_tower hU C A hp h hs.le hs' hq) w

theorem stageWeight_coarse [IsProbabilityMeasure μ] (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1)
    (hq : UnitLikelihood q) (hY : Integrable Y μ) :
    (∫ z, stageWeight U C A p s q z * Y z.1 ∂(μ.prod (normalVector ι))) =
      ∫ z, bridgeLikelihood U C A p q z.1 * Y z.1 ∂(μ.prod (normalVector ι)) := by
  have hh := stageWeight_unit U C A p s hq
  have hi : Integrable (fun z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) => Y z.1) (μ.prod (normalVector ι)) :=
    ((measurePreserving_fst (μ := μ) (ν := normalVector ι)).integrable_comp
      hY.aestronglyMeasurable).mpr hY
  have hj := likelihood_mul_integrable hh hi
  have hk := likelihood_mul_integrable
    (likelihood_preserving measurable_fst (bridgeLikelihood_unit U C A p hq)) hi
  simp only [Function.comp_apply] at hk
  rw [integral_prod _ hj,integral_prod _ hk]
  refine integral_congr_ae (ae_of_all _ fun w => ?_)
  simp only
  rw [integral_mul_const,stageWeight_initial hU C A hp h hs hs' hq,
    integral_const,probReal_univ,one_smul]

end FPP3
