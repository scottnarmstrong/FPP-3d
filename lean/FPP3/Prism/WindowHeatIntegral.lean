module

public import FPP3.Prism.WindowWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the heat-energy transfer over the coarse data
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

theorem profileRemainder_weighted [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : (rowRadius n j k : ℝ) ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*(rowRadius n j k : ℝ))
    (hm : m ≤ youngLevel n) (hs : SquareTilt (remainderBound (stripEnergy f a b c D 1)) θ)
    (hq : UnitLikelihood q) {l : ℕ} (hl : 0 < l) (u : ℝ) (d : CrossingRecord N J) :
    (∫ w, bridgeLikelihood U C (t+10) (exposureVariance k) q w *
      heatMoment (driftStrip C t n h (rowRadius n j k) m) l (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t d w) ∂μ) ≤
      2 * (∫ z, stageWeight U C (t+10) (exposureVariance k) (exposureVariance (k+l)) q z *
      heatEnergy (driftStrip C t n h (rowRadius n j k) m) (1-exposureVariance l) (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t d z.1) z.2 ∂(μ.prod (normalVector ι))) +
      2 * exposureVariance m * ((∫ w, weightedExposure (windowInformation U C (t+10) 1 q t n j k (m+l) w) ∂μ) / θ) := by
  have hp := (exposureVariance_bounds k).1
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  have hv0 : 0 ≤ v := (Nat.cast_nonneg _).trans hv
  have hi := profileRemainder_heat_integrable (μ := μ) (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hp hr hv0 hv' hh (driftStrip C t n h (rowRadius n j k) m) l u d
  have hj := likelihood_mul_integrable (stageWeight_unit U C (t+10)
    (exposureVariance k) (exposureVariance (k+l)) hq) hi
  have hk := weighted_window_integrable (μ := μ) U C (t+10) 1 hq t n j k (m+l)
  have he (w : WhiteNoiseConfig (Pt 2)) := profileRemainder_transfer (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hsmall hv hv' hh hm hs hq l u d w
  simp_rw [stageWeight_dyadic hU C (t+10) k hl q] at he
  rw [integral_prod _ hj,← integral_const_mul,← integral_div,← integral_const_mul,
    ← integral_add (hj.integral_prod_left.const_mul 2)
      ((hk.div_const θ).const_mul (2*exposureVariance m))]
  refine integral_mono_of_nonneg (ae_of_all _ fun w => ?_)
    ((hj.integral_prod_left.const_mul 2).add ((hk.div_const θ).const_mul (2*exposureVariance m)))
    (ae_of_all _ he)
  exact mul_nonneg ((bridgeLikelihood_unit U C (t+10) (exposureVariance k) hq).2 w).1
    (heatMoment_nonneg _ _ _)

end FPP3
