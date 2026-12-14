module

public import FPP3.Prism.WindowPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh variance left in a partially exposed cone prediction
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

theorem windowPrice_age (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hA : A ≤ t+10)
    (hB : t - 4 * (rowRadius n j k : ℝ) ≤ B)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k) (m : ℕ)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    UnobservedLipSq (stripEnergy f a b c D (blockRadius n m j k) * s)
      (ageWindow C t n m j k) (windowPrice U C s A B r f σ Q δ W c u t d ν) := by
  by_cases hm : m < youngLevel n
  · have hr := hsmall.trans (blockRadius_anti n j k hm.le)
    refine windowPrice_local hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hr ?_ r u d ν
    intro i hi hj hu'
    by_contra! hlt
    apply hu'
    apply mem_ageStrip.mpr
    rw [ageBottom,ite_eq_left hm]
    unfold blockRadius at hlt
    exact ⟨by linarith only [hlt],by linarith only [hi,hB]⟩
  have he : DependsOn (windowPrice U C s A B r f σ Q δ W c u t d ν) (ageWindow C t n m j k) := by
    refine windowPrice_dependsOn h ?_ s r f σ Q δ W c u t d ν
    intro i hi hj
    apply mem_ageStrip.mpr
    simp only [ageBottom,hm,↓reduceIte]
    exact ⟨by linarith only [hj,hA],by linarith only [hi,hB]⟩
  exact unobservedLipSq_mono (unobservedLipSq_zero he)
    (mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc (blockRadius_pos n m j k).le) hs) (Set.Subset.refl _)

theorem blockRadius_le (n : ℝ) (m j k : ℕ) :
    blockRadius n m j k ≤ 4 * rowRadius n j k := by
  have hh := blockRadius_anti n j k (Nat.zero_le m)
  simp only [blockRadius,pow_zero,div_one] at hh
  unfold blockRadius
  linarith only [hh,Nat.cast_nonneg (α := ℝ) (rowRadius n j k)]

theorem window_stage_energy (f : 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (a b c D n s : ℝ) (m j k : ℕ) :
    2 * ((stripEnergy f a b c D (4 * rowRadius n j k) * s) * exposureVariance (m+1) +
      stripEnergy f a b c D (blockRadius n m j k) * s) = 6 * (stripEnergy f a b c D (blockRadius n m j k) * s) := by
  unfold stripEnergy exposureVariance blockRadius
  rw [pow_succ]
  ring

theorem windowPrice_variation (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hA : A ≤ t+10)
    (hB : t - 4 * (rowRadius n j k : ℝ) ≤ B)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k) (m : ℕ)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    normalVariation (projectionLeft (ageWindow C t n m j k) (exposureVariance (m+1)))
      (projectionRight (ageWindow C t n m j k) (exposureVariance (m+1)))
      (windowPrice U C s A B r f σ Q δ W c u t d ν) ≤
      (π/2)^2 * (6 * (stripEnergy f a b c D (blockRadius n m j k) * s)) := by
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  have hl := windowPrice_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hr hB r u d ν
  have ht := windowPrice_age hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hA hB hsmall m r u d ν
  have hL := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc
    (zero_le_one.trans (hW.trans hr))) hs
  have hR := mul_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc
    (blockRadius_pos n m j k).le) hs
  rw [← window_stage_energy]
  exact projection_variation_le hL hl hR ht (by unfold exposureVariance; positivity)

end FPP3
