module

public import FPP3.Prism.ProfileAges
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform and local sensitivity of the nonlinear price increment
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

noncomputable def remainderCost (E : ℝ) : ℝ := 2*(16*E+(π/2)^2*(16*E))

noncomputable def remainderBound (E : ℝ) : ℝ := remainderCost E + (π/2)^2*remainderCost E

theorem remainderCost_nonneg (he : 0 ≤ E) : 0 ≤ remainderCost E := by
  unfold remainderCost
  positivity

theorem remainderBound_nonneg (he : 0 ≤ E) : 0 ≤ remainderBound E := by
  have hh := remainderCost_nonneg he
  unfold remainderBound
  positivity

theorem remainderCost_le (he : 0 ≤ E) : remainderCost E ≤ remainderBound E :=
  le_add_of_nonneg_right (mul_nonneg (sq_nonneg _) (remainderCost_nonneg he))

theorem remainderBound_le (he : 0 ≤ E) : (π/2)^2*remainderCost E ≤ remainderBound E :=
  le_add_of_nonneg_left (remainderCost_nonneg he)

theorem remainder_local_pair {F G : (ι → ℝ) → ℝ} {β : Finset ι} {T : Set ι}
    (he : 0 ≤ E) (h : EuclideanLipSq (16*E) (fun x => F x - G x))
    (hf : UnobservedLipSq (4*E*exposureVariance m) T F)
    (hg : UnobservedLipSq (4*E*exposureVariance m) T G) :
    UnobservedLipSq (remainderCost E * exposureVariance m) T
      (blockRemainder β (fun x => F x-G x)) := by
  have hp := (exposureVariance_bounds m).1
  have hh := blockRemainder_unobserved (by positivity) h (by positivity)
    (unobservedLipSq_sub hf hg) β
  convert hh using 1
  unfold remainderCost
  ring

theorem profileRemainder_local (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*(rowRadius n j k : ℝ))
    (hm : m ≤ youngLevel n) (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    UnobservedLipSq (remainderCost (stripEnergy f a b c D 1) * exposureVariance m)
      {i | Pt.lon (C i) < t-4*blockRadius n m j k} (profileRemainder U C p v h (rowRadius n j k) f σ Q δ W c u t d w) := by
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  exact remainder_local_pair (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one)
    (profileIncrement_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh u d w)
    (profileValue_local hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hsmall (hv.trans hv') hm u d w)
    (profileValue_local hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hsmall hv hm u d w)

theorem profileRemainder_age (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*(rowRadius n j k : ℝ))
    (m : ℕ) (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    UnobservedLipSq (remainderCost (stripEnergy f a b c D 1) * exposureVariance m)
      (ageWindow C t n m j k) (profileRemainder U C p v h (rowRadius n j k) f σ Q δ W c u t d w) := by
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  exact remainder_local_pair (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one)
    (profileIncrement_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh u d w)
    (profileValue_age hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hsmall (hv.trans hv') hh m u d w)
    (profileValue_age hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hsmall hv (hv'.trans hh) m u d w)

end FPP3
