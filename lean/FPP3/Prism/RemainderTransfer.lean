module

public import FPP3.Prism.RemainderAges
public import FPP3.Prism.HeatPartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise change of law for the nonlinear price increment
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

theorem exposureVariance_add (j k : ℕ) :
    exposureVariance (j+k) = exposureVariance j * exposureVariance k := by
  simp only [exposureVariance,pow_add]
  field_simp

theorem profileRemainder_transfer (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : (rowRadius n j k : ℝ) ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*(rowRadius n j k : ℝ))
    (hm : m ≤ youngLevel n) (hs : SquareTilt (remainderBound (stripEnergy f a b c D 1)) θ)
    (hq : UnitLikelihood q) (l : ℕ) (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    bridgeLikelihood U C (t+10) (exposureVariance k) q w *
      heatMoment (driftStrip C t n h (rowRadius n j k) m) l (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t d w) ≤
      2 * (∫ x, (normalAverage (fun _ => √(1-exposureVariance l)) (fun _ => √(exposureVariance l))
          (terminalLikelihood U C (t+10) (exposureVariance k) q w)) x *
          heatEnergy (driftStrip C t n h (rowRadius n j k) m) (1-exposureVariance l) (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t d w) x ∂normalVector ι) +
      2*exposureVariance m * (weightedExposure (windowInformation U C (t+10) 1 q t n j k (m+l) w) / θ) := by
  have hp := (exposureVariance_bounds k).1
  obtain ⟨hl,hl'⟩ := exposureVariance_bounds l
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  have hr' : 0 ≤ (rowRadius n j k : ℝ) := Nat.cast_nonneg _
  have hv0 := hr'.trans hv
  have hB : ∀ i ∈ driftStrip C t n h (rowRadius n j k) m, i ∉ {i | Pt.lon (C i) < t-4*blockRadius n m j k} := by
    intro i hi
    exact (driftStrip_bounds hr' (hv.trans hv') hh hi).1.not_gt
  have hy (a' : ℕ) :
      UnobservedLipSq (exposureVariance m*(exposureVariance l*
        (remainderBound (stripEnergy f a b c D 1)*exposureVariance a')))
        (windowSchedule C t n j k (m+l) a') (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t d w) := by
    have hu' := profileRemainder_age (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hsmall hv0 hv' hh
      (m+l+a') u d w
    refine unobservedLipSq_mono hu' ?_ (Subset.refl _)
    rw [exposureVariance_add (m+l),exposureVariance_add m]
    have hu'' := mul_le_mul_of_nonneg_right (remainderCost_le he)
      (mul_nonneg (mul_nonneg (exposureVariance_bounds m).1.le hl.le) (exposureVariance_bounds a').1.le)
    exact hu''.trans_eq (by ring)
  have hc' := remainderCost_nonneg he
  have hx := profileRemainder_local (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hsmall hv0 hv' hh hm u d w
  rw [mul_comm] at hx
  exact windowHeat_scaled hU C (t+10) hq w t n j k (m+l) hl hl'
    (exposureVariance_antitone (Nat.le_add_left _ _)) (exposureVariance_bounds m).1
    hc' (profileRemainder_lip (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv0 hv' hh u d w)
    hc' hx hB (remainderBound_nonneg he) (remainderBound_le he) hy hs

end FPP3
