module

public import FPP3.Prism.WindowNormalization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The normalized window satisfies the displacement hypotheses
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

theorem windowPrice_profile (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 < s) (hs' : s ≤ 1) (h : B ≤ A) (hA : A ≤ t+10)
    (hB : t - 4 * (rowRadius n j k : ℝ) ≤ B)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hz : √(blockRadius n m j k*s) ≤ Q)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    DisplacementProfile (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) m
      {i | Pt.lon (C i) < t-4*blockRadius n m j k} (windowSchedule C t n j k m)
      (fun x => (1/√(blockRadius n m j k*s)) * windowPrice U C s A B r f σ Q δ W c u t d ν x) := by
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have he := stripEnergy_nonneg f D ha hb' hc zero_le_one
  have hk := pathCurvature_nonneg f ha hb' ((abs_nonneg _).trans (hD 0).1)
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  have hr' := hsmall.trans (blockRadius_anti n j k hm)
  have hr'' : W ≤ 4*blockRadius n m j k := by linarith only [hW,hr']
  have hu' := blockRadius_pos n m j k
  refine ⟨he,by positivity,?_,?_,?_,?_⟩
  · have hl := windowPrice_lipschitz hf hσ ha hb hU hu (fun z => (hD z).1) hc hW hQ hδ hδ' hs.le h hr hB r u d ν
    have hh := euclideanLipSq_scale hl (1/√(blockRadius n m j k*s))
    rwa [window_scaled_global f a b c D n hs] at hh
  · have ht := windowPrice_unobserved (t := t) hf hσ ha hb hU hu (fun z => (hD z).1) hc hW hQ hδ hδ'
      hs.le h hr'' r u d ν
    have hh := unobservedLipSq_scale ht (1/√(blockRadius n m j k*s))
    have hy := block_scaled_energy f a b c D n hs m j k 4
    rw [mul_comm (blockRadius n m j k) 4,mul_comm (stripEnergy f a b c D 1) 4] at hy
    rwa [hy] at hh
  · have ht := windowPrice_semiconcave (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
      hs.le h hr'' r u d ν
    refine blockSemiconcave_mono (blockSemiconcave_scale ht
      (show 0 ≤ (1/√(blockRadius n m j k*s)) by positivity)) ?_
    rw [stripEnergy_scale f a b c D (4*_)]
    exact scaled_curvature he hk (hW.trans hr') hs hs' hz
  intro l
  have ht := windowPrice_age hf hσ ha hb hU hu (fun z => (hD z).1) hc hW hQ hδ hδ'
    hs.le h hA hB hsmall (m+l) r u d ν
  have hh := unobservedLipSq_scale ht (1/√(blockRadius n m j k*s))
  rw [blockRadius_add,block_scaled_energy f a b c D n hs] at hh
  exact hh

end FPP3
