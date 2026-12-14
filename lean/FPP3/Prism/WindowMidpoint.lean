module

public import FPP3.Prism.WindowAge
public import FPP3.Prism.ProfileMidpoint
public import FPP3.Prism.ContactError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Directional bounds for a fixed age block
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

theorem windowPrice_direction (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    {v : ι → ℝ} (hv : ∀ i, v i ≠ 0 → t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    (windowPrice U C s A B r f σ Q δ W c u t d ν (x+v) -
      windowPrice U C s A B r f σ Q δ W c u t d ν x)^2 ≤
        (stripEnergy f a b c D R * s) * (∑ i, v i^2) := by
  have hh (i : ι) (hi : (cutIncrement C s A B * ((x+v)-x)) i ≠ 0) : t - R ≤ Pt.lon (C i) := by
    apply hv i
    simpa only [add_sub_cancel_left] using (right_ne_zero_of_mul hi)
  have he := windowPrice_shift hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR hh r u d ν
  simpa only [Pi.add_apply,add_sub_cancel_left] using he

theorem windowPrice_midpoint (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    {v : ι → ℝ} (hv : ∀ i, v i ≠ 0 → t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    windowPrice U C s A B r f σ Q δ W c u t d ν (x+v) +
      windowPrice U C s A B r f σ Q δ W c u t d ν (x-v) ≤
    2 * windowPrice U C s A B r f σ Q δ W c u t d ν x +
      2 * ((pathCurvature f a b D + stripEnergy f a b c D R / Q) * s * (∑ i, v i^2)) := by
  have hh (i : ι) (hi : (cutIncrement C s A B * v) i ≠ 0) : t - R ≤ Pt.lon (C i) :=
    hv i (right_ne_zero_of_mul hi)
  have he := priceProfile_midpoint hf hσ ha hb hU hu hD hc hW hR hQ hδ hδ' hh r u d
    (revealNoise U C s A B ν x)
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hK := pathCurvature_nonneg f ha hb' ((abs_nonneg _).trans (hD 0).1)
  have hE := stripEnergy_nonneg f D ha hb' hc (zero_le_one.trans (hW.trans hR))
  have hk := add_nonneg hK (div_nonneg hE hQ.le)
  unfold windowPrice
  rw [revealNoise_shift U C s A B ν (x+v) x,revealNoise_shift U C s A B ν (x-v) x,
    add_sub_cancel_left,sub_right_comm x v x,sub_self,zero_sub,mul_neg]
  refine he.trans (add_le_add_right (mul_le_mul_of_nonneg_left ?_ (by norm_num)) _)
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left (cutIncrement_sq h hs C v) hk

end FPP3
