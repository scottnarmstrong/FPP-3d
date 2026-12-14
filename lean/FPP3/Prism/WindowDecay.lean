module

public import FPP3.Prism.DisplacementDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Displacement variance for the actual cone predictions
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

theorem windowPrice_displacement_decay (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 < s) (hs' : s ≤ 1) (h : B ≤ A) (hA : A ≤ t+10)
    (hB : t - 4 * (rowRadius n j k : ℝ) ≤ B)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hz : √(blockRadius n m j k*s) ≤ Q)
    {v : ι → ℝ} (hv : ∀ i, v i ≠ 0 → t-4*blockRadius n m j k ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (l : ℕ) :
    projectedVariance (windowSchedule C t n j k m) (remainingSchedule m)
      (forwardDifference (fun x => (1/√(blockRadius n m j k*s)) * windowPrice U C s A B r f σ Q δ W c u t d ν x) v) l ≤
      displacementCost (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1))*(∑ i, v i^2)*((15/16:ℝ)^l)^2 := by
  have hv0 (i : ι) (hi : i ∈ {i | Pt.lon (C i) < t-4*blockRadius n m j k}) : v i = 0 :=
    Classical.byContradiction fun hh => (not_lt_of_ge (hv i hh)) hi
  exact displacement_variance_decay (windowPrice_profile hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hs hs' h hA hB hsmall hm hz r u d ν) hv0 l

theorem windowPrice_dyadic_decay (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hbudget : log n ≤ E)
    (hEn : E^11000 ≤ n) (hk : k ∈ exposureLevels n)
    (hscale : W ≤ E^500)
    (hs : 0 < s) (hs' : s ≤ exposureVariance k)
    (h : B ≤ A) (hA : A ≤ t+10) (hB : t-4*(rowRadius n j k : ℝ) ≤ B)
    (hm : m ≤ youngLevel n)
    (hz : √(exposureVariance k * (rowRadius n j k : ℝ)) ≤ Q)
    {v : ι → ℝ} (hv : ∀ i, v i ≠ 0 → t-4*blockRadius n m j k ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (l : ℕ) :
    projectedVariance (windowSchedule C t n j k m) (remainingSchedule m)
      (forwardDifference (fun x => (1/√(blockRadius n m j k*s)) * windowPrice U C s A B r f σ Q δ W c u t d ν x) v) l ≤
      displacementCost (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1))*(∑ i, v i^2)*((15/16:ℝ)^l)^2 := by
  have hh := hscale.trans (blockRadius_lower hn hL hbudget hEn hk le_rfl j)
  have he : blockRadius n m j k ≤ rowRadius n j k := by
    simpa only [blockRadius,pow_zero,div_one] using blockRadius_anti n j k (Nat.zero_le m)
  have hv' := (scaledVariance_bounds (p := 1) zero_le_one le_rfl k).2
  rw [one_mul] at hv'
  refine windowPrice_displacement_decay hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hs (hs'.trans hv') h hA hB hh hm ?_ hv r u d ν l
  refine le_trans (sqrt_le_sqrt ?_) hz
  rw [mul_comm (exposureVariance k)]
  exact mul_le_mul he hs' hs.le (Nat.cast_nonneg _)

end FPP3
