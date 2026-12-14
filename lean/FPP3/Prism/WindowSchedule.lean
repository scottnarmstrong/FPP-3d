module

public import FPP3.Prism.WindowMidpoint
public import FPP3.Prism.ProjectionLikelihood
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Successive age and variance scales of the nested experiment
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

noncomputable def windowSchedule (C : ι → Pt 2) (t n : ℝ) (j k m l : ℕ) : Set ι :=
  ageWindow C t n (m+l) j k

noncomputable def remainingSchedule (m l : ℕ) : ℝ :=
  exposureVariance (m+l+1)

theorem windowSchedule_mono (C : ι → Pt 2) (t n : ℝ) (j k m : ℕ) :
    Monotone (windowSchedule C t n j k m) :=
  fun _ _ h => ageWindow_mono C t n j k (Nat.add_le_add_left h m)

theorem remainingSchedule_bounds (m l : ℕ) :
    0 < remainingSchedule m l ∧ remainingSchedule m l < 1 := by
  unfold remainingSchedule exposureVariance
  refine ⟨by positivity,?_⟩
  rw [div_lt_one (by positivity)]
  exact one_lt_pow₀ (by norm_num) (by omega)

theorem remainingSchedule_anti (m : ℕ) : Antitone (remainingSchedule m) := by
  intro i j h
  unfold remainingSchedule exposureVariance
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))

theorem windowSchedule_information {q : WhiteNoiseConfig (Pt 2) → ℝ} (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) (t n : ℝ) (j k m l : ℕ) :
    projectedEntropy (windowSchedule C t n j k m) (remainingSchedule m)
      (terminalLikelihood U C A (p*exposureVariance k) q w) l =
    blockInformation U C A (p*exposureVariance k) (p*exposureVariance (k+(m+l+1)))
      q (ageWindow C t n (m+l) j k) w :=
  projected_dyadic_information hU C A hp hp' hq w _ k (show 0 < m+l+1 by omega)

theorem windowSchedule_variation (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hA : A ≤ t+10)
    (hB : t - 4 * (rowRadius n j k : ℝ) ≤ B)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k) (m l : ℕ)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    projectedVariance (windowSchedule C t n j k m) (remainingSchedule m)
      (windowPrice U C s A B r f σ Q δ W c u t d ν) l ≤
      (π/2)^2 * (6 * (stripEnergy f a b c D (blockRadius n m j k) * s)) * exposureVariance l := by
  refine (windowPrice_variation hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hA hB hsmall (m+l) r u d ν).trans_eq ?_
  unfold stripEnergy exposureVariance blockRadius
  rw [pow_add]
  ring

end FPP3
