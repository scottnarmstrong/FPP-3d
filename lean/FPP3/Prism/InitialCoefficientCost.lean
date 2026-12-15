module

public import FPP3.Prism.InitialCoefficient
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Average price coefficient error on a fixed record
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
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {β : Finset ι}
    {L : ℝ}

theorem initialCoefficient_cost [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (hβ : ageStrip C t v h ⊆ β)
    (hq : UnitLikelihood q) (hF : Measurable F) (hL : 0 ≤ L) (hF' : ∀ w i, |F w i| ≤ L)
    (u : ℝ) (d : CrossingRecord N J) :
    (∫ w, bridgeLikelihood U C (t+10) p q w *
      markDifference (blockCoefficient (ageStrip C t v h)
        (profileIncrement U C p v h r f σ Q δ W c u t d w))
      (fun _ => maskedSlope (ageStrip C t v h) (bridgeMarks U C (t+10) p q F w)) ∂μ) ≤
      atomSlope μ U C (t+10) (t-h) p p r q F β f σ Q δ W c u t d := by
  let T (w) := stageSlope U C (t+10) (t-h) p p r q F β f σ Q δ W c u t d (w,0)
  have hm := bridgeLikelihood_unit U C (t+10) p hq
  have ht : Measurable T :=
    (measurable_stageSlope hf hσ.continuous ha hb hu (le_refl (t+10)) hq hF
      β (t-h) p p r Q δ W c u d).comp (measurable_id.prodMk measurable_const)
  have he := preserving_integral_real (measurePreserving_fst (μ := μ) (ν := normalVector ι))
    (hm.1.mul ht)
  rw [← initialSlope_integral]
  refine le_trans ?_ (le_of_eq he.symm)
  have hi : Integrable T μ :=
    initialSlope_integrable hf hσ.continuous ha hb hu (le_refl (t+10)) hQ hδ hδ' hq hF hL hF'
      β (t-h) p r W c u d
  refine integral_mono_of_nonneg (ae_of_all _ fun w =>
    mul_nonneg (hm.2 w).1 (markDifference_nonneg _ _))
    (likelihood_mul_integrable hm hi) (ae_of_all _ fun w => ?_)
  exact mul_le_mul_of_nonneg_left (initialCoefficient_slope hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh
    hβ q F u d w) (hm.2 w).1

end FPP3
