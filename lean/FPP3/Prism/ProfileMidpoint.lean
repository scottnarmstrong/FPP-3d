module

public import FPP3.Prism.ConeMidpoint
public import FPP3.Prism.MidpointMean
public import FPP3.Prism.ProfileShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A midpoint inequality for the prediction

The coefficient consists of the uniform curvature of one path and
the local Lipschitz energy divided by Q. It applies to arbitrary
fresh amplitudes at a fixed record.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b c W t D R : ℝ}
  {C : ι → Pt 2} {v : ι → ℝ} {y : Pt 2}
  {Q δ u : ℝ} {N J : ℕ}

theorem profileResidual_midpoint (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv (deriv σ) t| ≤ D) (W c : ℝ)
    (r : ι → ℝ) (u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (v z : ι → ℝ) :
    profileResidual U r f σ W c u t d (noiseShift U ν v) z +
      profileResidual U r f σ W c u t d (noiseShift U ν (-v)) z ≤
    2 * profileResidual U r f σ W c u t d ν z +
      2 * (pathCurvature f a b D * (∑ i, v i ^ 2)) := by
  rw [profileResidual_shift,profileResidual_shift,profileResidual]
  unfold coneResidual
  linarith only [conePrice_midpoint (y := decodedPosition u t d)
    hf hσ ha hb hU hu hD W c (noiseShift U ν (r*z)) v]

theorem priceProfile_midpoint (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hR : W ≤ R)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hv : ∀ i, v i ≠ 0 → t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    priceProfile U r f σ Q δ W c u t d (noiseShift U ν v) +
      priceProfile U r f σ Q δ W c u t d (noiseShift U ν (-v)) ≤
    2 * priceProfile U r f σ Q δ W c u t d ν +
      2 * ((pathCurvature f a b D + stripEnergy f a b c D R / Q) * (∑ i, v i ^ 2)) := by
  have hm (w) : Measurable (profileResidual U r f σ W c u t d w) :=
    measurable_fresh_slice (measurable_profileResidual hf hσ.continuous ha hb U r W c u t d) w
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hc' := pathCurvature_nonneg f ha hb' ((abs_nonneg _).trans (hD 0).1)
  have hk := stripEnergy_nonneg f D ha hb' hc (zero_le_one.trans (hW.trans hR))
  have hs : ∀ {w : ι → ℝ}, (∀ i, w i ≠ 0 → t - R ≤ Pt.lon (C i)) → ∀ z,
      (profileResidual U r f σ W c u t d (noiseShift U ν w) z -
        profileResidual U r f σ W c u t d ν z)^2 ≤
          stripEnergy f a b c D R * (∑ i, w i ^ 2) := by
    intro w hw z
    have hh := profileResidual_shift_bound hf hσ ha hb hU hu (fun t => (hD t).1)
      hc hW hR hw r u d ν z
    have h := pow_le_pow_left₀ (abs_nonneg _) hh 2
    rwa [sq_abs,sq_sqrt (mul_nonneg hk (Finset.sum_nonneg fun _ _ => sq_nonneg _))] at h
  have hs' := hs (w := -v) (fun i hi => hv i (by simpa only [Pi.neg_apply,neg_ne_zero] using hi))
  simp only [Pi.neg_apply,neg_sq] at hs'
  refine (meanPrice_midpoint (P := normalVector ι) hQ hδ hδ'
    (mul_nonneg hc' (Finset.sum_nonneg fun _ _ => sq_nonneg _)) (hm ν) (hm _) (hm _)
    (profileResidual_midpoint hf hσ ha hb hU hu (fun t => (hD t).2) W c r u t d ν v)
    (hs hv) hs').trans_eq ?_
  unfold priceProfile
  ring

end FPP3
