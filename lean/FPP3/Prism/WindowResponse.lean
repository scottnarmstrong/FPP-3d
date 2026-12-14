module

public import FPP3.Prism.WindowMidpoint
public import FPP3.Prism.FiniteSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian response of an observed window on local coordinates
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

theorem windowPrice_unobserved (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    UnobservedLipSq (stripEnergy f a b c D R * s) {i | Pt.lon (C i) < t-R}
      (windowPrice U C s A B r f σ Q δ W c u t d ν) :=
  windowPrice_local hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR
    (fun _ _ _ hi => le_of_not_gt hi) r u d ν

theorem windowPrice_semiconcave (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    BlockSemiconcave ((pathCurvature f a b D + stripEnergy f a b c D R / Q) * s) {i | Pt.lon (C i) < t-R}
      (windowPrice U C s A B r f σ Q δ W c u t d ν) := by
  intro x v hv
  exact windowPrice_midpoint hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR
    (fun i hi => le_of_not_gt (fun h => hi (hv i h))) r u d ν x

theorem windowPrice_normalFirst (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    {Z : ℝ} (hZ : W ≤ Z) (hB : t-Z ≤ B)
    (I : Finset ι) (hI : ∀ i ∈ I, t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    (∑ i ∈ I, normalFirst (windowPrice U C s A B r f σ Q δ W c u t d ν) i^2) ≤
      (π/2)^2 * (stripEnergy f a b c D R * s) := by
  have hl := windowPrice_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hZ hB r u d ν
  have ht := windowPrice_unobserved (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR r u d ν
  have hL := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc (zero_le_one.trans (hW.trans hZ))) hs
  have hR' := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc (zero_le_one.trans (hW.trans hR))) hs
  exact normalFirst_local_sq (euclideanLipSq_lipschitz hL hl).continuous.measurable
    (euclideanLipSq_memLp hL hl) hR' ht I (fun i hi => not_lt_of_ge (hI i hi))

theorem windowPrice_linear (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    {Z : ℝ} (hZ : W ≤ Z) (hB : t-Z ≤ B)
    {v : ι → ℝ} (hv : ∀ i, v i ≠ 0 → t - R ≤ Pt.lon (C i)) (hv' : (∑ i, v i^2) ≤ 1)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    |(∫ x, forwardDifference (windowPrice U C s A B r f σ Q δ W c u t d ν) v x ∂normalVector ι) -
      (∑ i, normalFirst (windowPrice U C s A B r f σ Q δ W c u t d ν) i * v i)| ≤
      (∑ i, v i^2) * √((π/2)^2 * (stripEnergy f a b c D R * s)) := by
  have hl := windowPrice_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hZ hB r u d ν
  have ht := windowPrice_unobserved (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR r u d ν
  have hL := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc (zero_le_one.trans (hW.trans hZ))) hs
  have hR' := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc (zero_le_one.trans (hW.trans hR))) hs
  have hv0 (i : ι) (hi : i ∈ {i | Pt.lon (C i) < t-R}) : v i = 0 :=
    Classical.byContradiction fun hh => (not_lt_of_ge (hv i hh)) hi
  exact forwardDifference_linear hL hl hR' ht hv0 hv'

theorem windowPrice_chord (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    {Z : ℝ} (hZ : W ≤ Z) (hB : t-Z ≤ B)
    {v : ι → ℝ} (hv : ∀ i, v i ≠ 0 → t - R ≤ Pt.lon (C i)) (hv' : (∑ i, v i^2) ≤ 1) {α : ℝ} (hα : 0 ≤ α) (hα' : α ≤ 1)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    (∫ x, |α * forwardDifference (windowPrice U C s A B r f σ Q δ W c u t d ν) v x -
      forwardDifference (windowPrice U C s A B r f σ Q δ W c u t d ν) (α • v) x| ∂normalVector ι) ≤
      2*α*(∑ i, v i^2)*(((pathCurvature f a b D + stripEnergy f a b c D R / Q) * s)+√((π/2)^2 * (stripEnergy f a b c D R * s))) := by
  have hl := windowPrice_lipschitz hf hσ ha hb hU hu (fun z => (hD z).1) hc hW hQ hδ hδ' hs h hZ hB r u d ν
  have ht := windowPrice_unobserved (t := t) hf hσ ha hb hU hu (fun z => (hD z).1) hc hW hQ hδ hδ' hs h hR r u d ν
  have hL := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc (zero_le_one.trans (hW.trans hZ))) hs
  have hR' := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc (zero_le_one.trans (hW.trans hR))) hs
  have hv0 (i : ι) (hi : i ∈ {i | Pt.lon (C i) < t-R}) : v i = 0 :=
    Classical.byContradiction fun hh => (not_lt_of_ge (hv i hh)) hi
  have hm := windowPrice_semiconcave (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR r u d ν
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hk := pathCurvature_nonneg f ha hb' ((abs_nonneg _).trans (hD 0).1)
  have he := stripEnergy_nonneg f D ha hb' hc (zero_le_one.trans (hW.trans hR))
  exact forwardDifference_chord hL hl hR' ht
    (mul_nonneg (add_nonneg hk (div_nonneg he hQ.le)) hs) hm hv0 hv' hα hα'

end FPP3
