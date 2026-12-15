module

public import FPP3.Prism.ProfileIncrement
public import FPP3.Prism.WindowAge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Age-dependent Lipschitz bounds for the two normalized prices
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

theorem profile_scale_energy (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b c D n : ℝ)
    (hp : 0 < p) (j k m : ℕ) (u : ℝ) :
    (1/√(p*(rowRadius n j k : ℝ)))^2 * (stripEnergy f a b c D (u*blockRadius n m j k) * p) =
      u*stripEnergy f a b c D 1*exposureVariance m := by
  have hr : 0 < (rowRadius n j k : ℝ) := by
    simpa [blockRadius] using blockRadius_pos n 0 j k
  rw [div_pow,sq_sqrt (by positivity),stripEnergy_scale f a b c D (u*_)]
  unfold blockRadius exposureVariance
  field_simp

theorem profileValue_local (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : 0 ≤ h)
    (hm : m ≤ youngLevel n) (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    UnobservedLipSq (4*stripEnergy f a b c D 1*exposureVariance m)
      {i | Pt.lon (C i) < t-4*blockRadius n m j k} (profileValue U C (t+10) (t-h) p (rowRadius n j k) f σ Q δ W c u t d w) := by
  have hr : W ≤ 4*blockRadius n m j k := by
    linarith only [hW,hsmall.trans (blockRadius_anti n j k hm)]
  have he := windowPrice_unobserved (t := t) (B := t-h) (A := t+10)
    hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp.le (by linarith only [hv]) hr
    (cutRight C p (t-h)) u d (observedCenter U C p (t+10) w)
  have hz := unobservedLipSq_scale he (1/√(p*(rowRadius n j k : ℝ)))
  rw [profile_scale_energy _ _ _ _ _ _ hp] at hz
  exact hz

theorem profileValue_age (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : 0 ≤ h) (hh : h ≤ 4*(rowRadius n j k : ℝ))
    (m : ℕ) (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    UnobservedLipSq (4*stripEnergy f a b c D 1*exposureVariance m)
      (ageWindow C t n m j k) (profileValue U C (t+10) (t-h) p (rowRadius n j k) f σ Q δ W c u t d w) := by
  have he := windowPrice_age (t := t) (B := t-h) (A := t+10)
    hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp.le (by linarith only [hv]) le_rfl (by linarith only [hh])
    hsmall m (cutRight C p (t-h)) u d (observedCenter U C p (t+10) w)
  have hz := unobservedLipSq_scale he (1/√(p*(rowRadius n j k : ℝ)))
  have hu := profile_scale_energy f a b c D n hp j k m 1
  rw [one_mul,one_mul] at hu
  rw [hu] at hz
  have hs := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact unobservedLipSq_mono hz (mul_le_mul_of_nonneg_right
    (by linarith only [hs]) (exposureVariance_bounds m).1.le) (Subset.refl _)

end FPP3
