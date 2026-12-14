module

public import FPP3.Prism.ConeLipschitz
public import FPP3.Prism.ContactError
import Mathlib.Tactic.Linarith

/-!
# Uniform midpoint curvature of the restricted price

Use a single competitor at the central input for both displaced
costs. Its linear terms cancel exactly, leaving the deterministic
local occupancy factor in the quadratic remainder.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b c W t D R : ℝ}
  {C : ι → Pt 2} {v : ι → ℝ} {y : Pt 2}

theorem conePrice_midpoint (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv (deriv σ) t| ≤ D) (W c : ℝ)
    (ν : WhiteNoiseConfig (Pt 2)) (v : ι → ℝ) :
    conePrice W (coneSlope c) (convolutionDensity f σ (noiseShift U ν v)) y +
      conePrice W (coneSlope c) (convolutionDensity f σ (noiseShift U ν (-v))) y ≤
        2 * conePrice W (coneSlope c) (convolutionDensity f σ ν) y +
        2 * (pathCurvature f a b D * (∑ i, v i ^ 2)) := by
  let P := fun q => conePrice W (coneSlope c) (convolutionDensity f σ q) y
  let X := (P (noiseShift U ν v) + P (noiseShift U ν (-v))) / 2 -
    pathCurvature f a b D * (∑ i, v i ^ 2)
  have he : X ≤ P ν := by
    by_cases hex : ∃ γ, ConePath W (coneSlope c) y γ
    · refine le_conePrice_on_bounded (hσ.continuous.comp (continuous_noiseField hf ν)) ha
        (fun _ => hb _) hex ?_
      intro γ hγ hlen
      have hh := pathCost_taylor hf hσ (fun t => ha.le.trans (hb t).1) hD hU hu
        (fun i => hlen (C i)) ν
      have h₁ := (abs_le.mp (hh v)).2
      have h₂ := (abs_le.mp (hh (-v))).2
      simp only [Pi.neg_apply,neg_mul,Finset.sum_neg_distrib,neg_sq] at h₂
      have hp (w : ι → ℝ) := conePrice_le (convolutionDensity f σ (noiseShift U ν w)) hγ
      unfold X P pathCurvature
      linarith only [h₁,h₂,hp v,hp (-v)]
    have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
    have hK := pathCurvature_nonneg f ha hb' ((abs_nonneg _).trans (hD 0))
    have hh := mul_nonneg hK (Finset.sum_nonneg (s := Finset.univ) fun i _ => sq_nonneg (v i))
    have hp (w : ι → ℝ) : P (noiseShift U ν w) = P ν := conePrice_empty hex _ _
    unfold X
    rw [hp,hp]
    linarith only [hh]
  unfold X P at he
  linarith only [he]

end FPP3
