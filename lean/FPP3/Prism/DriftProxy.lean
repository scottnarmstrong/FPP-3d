module

public import FPP3.Prism.SlopeYoung
public import FPP3.Prism.BridgeMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the proxy estimate over the observed field and an auxiliary vector
-/

public section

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
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L η : ℝ}
    {X : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) → ℝ}

theorem score_mul_integrable [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A s : ℝ)
    (hq : UnitLikelihood q) (hX : Measurable X) (hM : ∀ z, |X z| ≤ M) (i : ι) :
    Integrable (fun z => bridgeLikelihood U C A s q z.1 * bridgeDrift U C A s q z.1 i * X z) (μ.prod (normalVector ι)) := by
  simp_rw [bridgeDrift_weight U C A s hq]
  exact bounded_product_integrable
    ((measurable_bridgeScore U C A s hq i).comp measurable_fst)
    (fun z => bridgeScore_abs U C A s hq z.1 i) hX hM

theorem proxy_error_integrable [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A s : ℝ)
    (hq : UnitLikelihood q)
    (hF : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L)
    (hX : Measurable X) (hM : ∀ z, |X z| ≤ M) :
    Integrable (fun z => bridgeLikelihood U C A s q z.1 * (X z-bridgeMark U C A s q F z.1)^2) (μ.prod (normalVector ι)) := by
  have hh := measurable_bridgeMark U C A s hq hF
  have he (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : |X z-bridgeMark U C A s q F z.1| ≤ M+L :=
    (abs_sub _ _).trans (add_le_add (hM z) (bridgeMark_bound U C A s hq hF hL hb z.1))
  have hm := likelihood_preserving (f := @Prod.fst _ (ι → ℝ)) measurable_fst
    (bridgeLikelihood_unit U C A s hq)
  exact likelihood_mul_integrable hm (bounded_square_integrable (hX.sub (hh.comp measurable_fst)) he)

theorem driftPair_lift [IsProbabilityMeasure μ] (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A s : ℝ) (q F : WhiteNoiseConfig (Pt 2) → ℝ) (i : ι) :
    (∫ z, bridgeLikelihood U C A s q z.1 * bridgeDrift U C A s q z.1 i * bridgeMark U C A s q F z.1 ∂μ.prod (normalVector ι)) =
      driftPair μ U C A s q F i := by
  rw [integral_fun_fst (μ := μ) (ν := normalVector ι)
    (fun w => bridgeLikelihood U C A s q w * bridgeDrift U C A s q w i * bridgeMark U C A s q F w),probReal_univ,one_smul,driftPair]
  simp only [mul_assoc]

theorem scalar_drift_lift [IsProbabilityMeasure μ] (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A s : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (i : ι) :
    (∫ z, bridgeLikelihood U C A s q z.1 * bridgeDrift U C A s q z.1 i^2 ∂μ.prod (normalVector ι)) =
      meanDriftEnergy μ U C A s q {i} := by
  rw [integral_fun_fst (μ := μ) (ν := normalVector ι)
    (fun w => bridgeLikelihood U C A s q w * bridgeDrift U C A s q w i^2),probReal_univ,one_smul]
  simp only [meanDriftEnergy,driftEnergy,Finset.sum_singleton]

theorem signed_drift_proxy [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hs : 0 < s) (hs' : s ≤ 1) (hq : UnitLikelihood q)
    (hF : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L)
    (hX : Measurable X) (hM : ∀ z, |X z| ≤ M)
    (hτ : τ ∈ Icc (0:ℝ) 1) (hη : 0 < η) (i : ι) :
    -τ*√s*(∫ z, bridgeLikelihood U C A s q z.1 * bridgeDrift U C A s q z.1 i * X z ∂μ.prod (normalVector ι)) ≤
      √s*|driftPair μ U C A s q F i| + (1/η)*(s*meanDriftEnergy μ U C A s q {i}) +
      (η*τ^2)*(∫ z, bridgeLikelihood U C A s q z.1 * (X z-bridgeMark U C A s q F z.1)^2 ∂μ.prod (normalVector ι)) := by
  have hi := score_mul_integrable (μ := μ) U C A s hq hX hM i
  have hj := score_mul_integrable (μ := μ) U C A s hq
    (X := fun z => bridgeMark U C A s q F z.1)
    ((measurable_bridgeMark U C A s hq hF).comp measurable_fst)
    (fun z => bridgeMark_bound U C A s hq hF hL hb z.1) i
  have hv := (scalar_drift_integrable (μ := μ) hU C A hs hs' hq i).comp_fst (normalVector ι)
  have he := proxy_error_integrable (μ := μ) U C A s hq hF hL hb hX hM
  rw [← driftPair_lift,← scalar_drift_lift]
  exact slope_young (P := μ.prod (normalVector ι)) (q := fun z => bridgeLikelihood U C A s q z.1)
    (v := fun z => bridgeDrift U C A s q z.1 i)
    (g := fun z => bridgeMark U C A s q F z.1) (f := X)
    hs.le hτ hη (fun z => ((bridgeLikelihood_unit U C A s hq).2 z.1).1) hi hj hv he
end FPP3
