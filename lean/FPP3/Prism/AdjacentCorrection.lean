module

public import FPP3.Prism.AdjacentProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian correction for adjacent innovation strips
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

theorem adjacent_profile_correction (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ R) (hR : R ≤ 4*r)
    (hγ : √(p*r) ≤ Q) (hτ : 0 < τ) (t : ℝ) (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    gaussianCorrection τ (profileEnergy U C p v R (2*r) f σ Q δ W c u t d w) ≤
      (gaussianCorrection τ (profileEnergy U C p v h r f σ Q δ W c u t d w) +
       gaussianCorrection τ (profileEnergy U C p h R r f σ Q δ W c u t d w))/2 +
      (((π/2)^2*(16*stripEnergy f a b c D 1)) + 2*((π/2)^2 * stripEnergy f a b c D 4 / 2)^2) * (√(p*r)/Q)/2 := by
  classical
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hL : 0 ≤ 16*stripEnergy f a b c D 1 := by positivity
  have hl := profileIncrement_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr
    hv hv' (hh.trans hR) u d w (t := t)
  have hl' := profileIncrement_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr
    (hv.trans hv') hh hR u d w (t := t)
  have h1 := blockEnergy_le hL hl (ageStrip C t v h)
  have h2 := profileIncrement_off_strip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh hR t u d w
  have h3 (i) (hi : i ∈ ageStrip C t h R) :
      normalFirst (profileIncrement U C p v h r f σ Q δ W c u t d w) i = 0 := by
    refine normalFirst_depends (euclideanLipSq_lipschitz hL hl).continuous.measurable
      (profileIncrement_depends hv hv' U C p r f σ Q δ W c u t d w) ?_
    exact fun hx => (mem_ageStrip.mp hi).1.not_gt (mem_ageStrip.mp hx).2
  have hr' : 0 < r := by linarith only [hW,hr]
  obtain ⟨hJ,hd⟩ := adjacent_age_strips C t hv' hh
  unfold profileEnergy
  rw [profileIncrement_double U C p v h R r]
  exact adjacent_block_correction (euclideanLipSq_memLp hL hl) (euclideanLipSq_memLp hL hl')
    (by positivity) ((div_le_one hQ).mpr hγ) hJ hd h1 h2 h3 hτ

end FPP3
