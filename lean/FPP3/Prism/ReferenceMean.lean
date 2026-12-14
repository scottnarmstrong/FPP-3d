module

public import FPP3.Prism.ReferenceLip
public import FPP3.Prism.GaussianUniformMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional mean in the reference experiment

The exponential identity and the Gaussian Lipschitz bound give a
small signed mean at each fixed coarse input and each realization
of the already revealed coordinates.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

variable {D r : ℝ}

theorem fresh_mean_of_lipschitz {F : (ι → ℝ) → ℝ} {L d : ℝ}
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hd : 0 < d)
    (he : (∫ x, exp (-d * F x) ∂normalVector ι) = 1) :
    0 ≤ (∫ x, F x ∂normalVector ι) ∧
      (∫ x, F x ∂normalVector ι) ≤ ((π/2)^2 * L / 2) * d := by
  refine reference_mean_bounds hd ((euclideanLipSq_memLp hL hf).integrable (by norm_num)) he ?_
  refine (normalVector_concentration hL hf (-d)).2.trans_eq ?_
  congr 1
  ring

theorem normalized_strip_energy (f : 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (a b c D : ℝ) (hp : 0 < p) (hr : 0 < r) :
    stripEnergy f a b c D (4*r) * p / (√(p*r))^2 = stripEnergy f a b c D 4 := by
  rw [sq_sqrt (by positivity)]
  unfold stripEnergy
  field_simp

theorem referenceChange_conditional_lipschitz (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : E ≤ B) (h' : B ≤ A) (hr : W ≤ 4*r)
    (hE : t - 4*r ≤ E) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) :
    EuclideanLipSq (stripEnergy f a b c D 4)
      (fun y => referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν
        (gaussianSplice {i | B < Pt.lon (C i)} x y)) := by
  have hr' : 0 < r := by linarith only [hW,hr]
  simp_rw [referenceChange_splice U C p _ h h']
  rw [← normalized_strip_energy f a b c D hp hr']
  exact referenceChange_new_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp.le h hr hE _ u d _

theorem referenceChange_conditional_mean (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : E ≤ B) (h' : B ≤ A) (hr : W ≤ 4*r)
    (hE : t - 4*r ≤ E) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) :
    let M := fun y => referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν
      (gaussianSplice {i | B < Pt.lon (C i)} x y)
    0 ≤ (∫ y, M y ∂normalVector ι) ∧ (∫ y, M y ∂normalVector ι) ≤
      ((π/2)^2 * stripEnergy f a b c D 4 / 2) * (√(p*r)/Q) := by
  have hr' : 0 < r := by linarith only [hW,hr]
  have hl := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 4)
  exact fresh_mean_of_lipschitz hl
    (referenceChange_conditional_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
      hp h h' hr hE u d ν x) (by positivity)
    (referenceChange_conditional_exponential hf hσ.continuous ha hb U C p h h'
      (by positivity) hQ hδ hδ' W c u t d ν x)

theorem normalized_reference_lipschitz (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : E ≤ B) (h' : B ≤ A) (hr : W ≤ 4*r)
    (hE : t - 4*r ≤ E) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (4 * stripEnergy f a b c D 4)
      (referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν) := by
  have hr' : 0 < r := by linarith only [hW,hr]
  rw [← normalized_strip_energy f a b c D hp hr']
  exact referenceChange_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp.le h h' hr hE _ u d ν

end FPP3
