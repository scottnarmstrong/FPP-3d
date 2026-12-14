module

public import FPP3.Prism.WeightedRectangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A displacement estimate conditional on the observed configuration
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}

theorem innovation_displacement_gap (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    {α : ℝ} (hα : 0 < α) (hα' : α ≤ 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2))
    (t n : ℝ) (j k m : ℕ)
    {F : (ι → ℝ) → ℝ} {E K θ : ℝ} {S : Set ι} {v : ι → ℝ}
    (hf : DisplacementProfile E K m S (windowSchedule C t n j k m) F)
    (hv : ∀ i ∈ S, v i = 0) (hv' : (∑ i, v i^2) ≤ 1)
    (hθ : 0 < θ) (hm : θ*√(4*E) ≤ 1) (hs : (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12) :
    |innovationGap U C A (α*exposureVariance k) q w (forwardDifference F v)| ≤
      weightedExposure (windowInformation U C A α q t n j k m w) / θ +
      displacementCoefficient E K θ * (∑ i, v i^2) * bridgeLikelihood U C A (α*exposureVariance k) q w := by
  have hh := displacement_gap (fun l => windowSchedule_mono C t n j k m (Nat.le_succ l))
    (terminalLikelihood_unit U C A (α*exposureVariance k) hq w) hf hv hv' hθ hm hs
  have he : projectedEntropy (windowSchedule C t n j k m) (remainingSchedule m)
      (terminalLikelihood U C A (α*exposureVariance k) q w) =
        windowInformation U C A α q t n j k m w :=
    funext (windowSchedule_information hU C A hα hα' hq w t n j k m)
  rw [he] at hh
  exact hh

variable {N J : ℕ} {a b Q δ W c u B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {D θ α : ℝ}

theorem windowPrice_displacement_gap (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (h : B ≤ A) (hA : A ≤ t+10)
    (hB : t - 4 * (rowRadius n j k : ℝ) ≤ B)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hz : √(blockRadius n m j k*(α*exposureVariance k)) ≤ Q)
    (hα : 0 < α) (hα' : α ≤ 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) {v : ι → ℝ} (hv : ∀ i, v i ≠ 0 → t-4*blockRadius n m j k ≤ Pt.lon (C i))
    (hv' : (∑ i, v i^2) ≤ 1)
    (hθ : 0 < θ) (hm' : θ*√(4*(stripEnergy f a b c D 1)) ≤ 1)
    (ht : (π/2)^2 * (θ^2 * (24*(stripEnergy f a b c D 1))) ≤ 1 / 12)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    |innovationGap U C A (α*exposureVariance k) q w (forwardDifference (fun x => (1/√(blockRadius n m j k*(α*exposureVariance k))) * windowPrice U C (α*exposureVariance k) A B r f σ Q δ W c u t d ν x) v)| ≤
      weightedExposure (windowInformation U C A α q t n j k m w) / θ +
      displacementCoefficient (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ * (∑ i, v i^2) * bridgeLikelihood U C A (α*exposureVariance k) q w := by
  have hv0 (i : ι) (hi : i ∈ {i | Pt.lon (C i) < t-4*blockRadius n m j k}) : v i = 0 :=
    Classical.byContradiction fun hh => (not_lt_of_ge (hv i hh)) hi
  have hs : 0 < (α*exposureVariance k) := by unfold exposureVariance; positivity
  have hs' := (scaledVariance_bounds hα.le hα' k).2
  have hh := windowPrice_profile hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs hs' h hA hB hsmall hm hz r u d ν
  exact innovation_displacement_gap hU C A hα hα' hq w t n j k m hh hv0 hv' hθ hm' ht

end FPP3
