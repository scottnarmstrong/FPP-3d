module

public import FPP3.Prism.ReferenceTower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian Lipschitz scales for normalized strip changes

The square of the Lipschitz bound in the newly exposed coordinates
is p times the strip energy divided by the square of the
normalization. A factor four covers all the terminal innovations.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

variable {D R S : ℝ}

theorem revealNoise_shift (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B : ℝ)
    (ν : WhiteNoiseConfig (Pt 2)) (x y : ι → ℝ) :
    revealNoise U C p A B ν x = noiseShift U (revealNoise U C p A B ν y)
      (cutIncrement C p A B * (x-y)) := by
  rw [revealNoise,revealNoise,noiseShift_add,mul_sub,add_sub_cancel]

theorem referencePrice_lipschitz (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 ≤ p) (h : B ≤ A) (hR : W ≤ R) (hB : t - R ≤ B)
    (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (stripEnergy f a b c D R * p) (referencePrice U C p A B f σ Q δ W c u t d ν) := by
  have hk := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (zero_le_one.trans (hW.trans hR))
  intro x y
  let v := cutIncrement C p A B * (x-y)
  have hv (i : ι) (hi : v i ≠ 0) : t - R ≤ Pt.lon (C i) := by
    have hh : cutIncrement C p A B i ≠ 0 := left_ne_zero_of_mul hi
    exact hB.trans (cutIncrement_support h hh).1.le
  have hh := priceProfile_shift hf hσ ha hb hU hu hD hc hW hR hQ hδ hδ' hv
    (cutRight C p B) u d (revealNoise U C p A B ν y)
  have he := pow_le_pow_left₀ (abs_nonneg _) hh 2
  rw [sq_abs,sq_sqrt (mul_nonneg hk (Finset.sum_nonneg fun _ _ => sq_nonneg _))] at he
  rw [referencePrice,referencePrice,revealNoise_shift U C p A B ν x y,mul_assoc]
  exact he.trans (mul_le_mul_of_nonneg_left (cutIncrement_sq h hp C (x-y)) hk)

theorem referenceChange_new_lipschitz (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 ≤ p) (h : B ≤ A) (hR : W ≤ R) (hB : t - R ≤ B)
    (S u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (stripEnergy f a b c D R * p / S^2)
      (referenceChange U C p A A B S f σ Q δ W c u t d ν) := by
  intro x y
  have hh := referencePrice_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp h hR hB u d ν x y
  rw [referenceChange,referenceChange,referencePrice_self,referencePrice_self,
    ← sub_div,sub_sub_sub_cancel_right,div_pow,div_mul_eq_mul_div]
  exact div_le_div_of_nonneg_right hh (sq_nonneg _)

theorem referenceChange_lipschitz (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 ≤ p) (h : E ≤ B) (h' : B ≤ A) (hR : W ≤ R) (hE : t - R ≤ E)
    (S u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (4 * (stripEnergy f a b c D R * p / S^2))
      (referenceChange U C p A B E S f σ Q δ W c u t d ν) := by
  intro x y
  have h₁ := referencePrice_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp (h.trans h') hR hE
    u d ν x y
  have h₂ := referencePrice_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp h' hR (hE.trans h)
    u d ν x y
  let F := referencePrice U C p A E f σ Q δ W c u t d ν
  let G := referencePrice U C p A B f σ Q δ W c u t d ν
  rw [referenceChange,referenceChange,← sub_div,div_pow,← mul_div_assoc,div_mul_eq_mul_div]
  apply div_le_div_of_nonneg_right _ (sq_nonneg _)
  have he := sq_nonneg ((F x - F y) + (G x - G y))
  unfold F G at he
  linarith only [h₁,h₂,he]

end FPP3
