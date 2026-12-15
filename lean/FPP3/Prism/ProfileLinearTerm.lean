module

public import FPP3.Prism.ProfileDirection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The linear innovation estimate for one crossing record and one strip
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
variable {i : ι} {α : ℝ} {ν : WhiteNoiseConfig (Pt 2)} {V : Finset ι}
    {z : ι → ℝ}


theorem profileValue_translation (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hU : OrthoTests U) (hp : p < 1) (hv : 0 ≤ v) (h r W c u t : ℝ)
    (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    StripTranslation (ageStrip C t v h) (observationDirection (bridgeScale p))
      (fun z => profileValue U C (t+10) (t-h) p r f σ Q δ W c u t d (bridgeNoise U C (t+10) 1 ν z)) := by
  refine ⟨boundedTest_observation (bounded_profileValue hf hσ ha hb hu hQ hδ hδ' _ _ _ _ _ _ _ d)
    (measurable_bridgeNoise U C (t+10) 1) ν,fun i hi l z x => ?_⟩
  obtain ⟨hi₁,hi₂⟩ := mem_ageStrip.mp hi
  exact profileValue_direction hU hp (B := t-h) (A := t+10) (C := C) (i := i)
    (by linarith only [hi₂]) (by linarith only [hi₁,hv]) f σ r Q δ W c u t d ν l z x

theorem profileValue_before (hv : 0 ≤ v) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p h r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    DependsOn (profileValue U C (t+10) (t-v) p r f σ Q δ W c u t d w) (↑(ageStrip C t v h) : Set ι)ᶜ := by
  intro x y he
  refine profileValue_depends hv U C p r f σ Q δ W c u t d w fun i hi => he i ?_
  exact fun hi' => ((mem_ageStrip.mp hi).2).not_ge (mem_ageStrip.mp hi').1

theorem profile_linear (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (hp' : p ≤ 1/2) (hq : UnitLikelihood q) (hτ : 0 < τ)
    (u t : ℝ) (d : CrossingRecord N J) :
    |(∫ w, bridgeLikelihood U C (t+10) p q w * blockLossPair (ageStrip C t v h) τ (profileIncrement U C p v h r f σ Q δ W c u t d) w ∂μ)| ≤
      2/τ^2 * linearCharge ((π/2)^2*(16*stripEnergy f a b c D 1)) (bridgeScale p^2 * (∫ w, q w ∂μ))
        (p * meanDriftEnergy μ U C (t+10) p q (ageStrip C t v h))
        (∫ w, bridgeLikelihood U C (t+10) p q w * blockSecondMoment (ageStrip C t v h) (profileIncrement U C p v h r f σ Q δ W c u t d) w ∂μ) := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hy := bounded_profileValue hf hσ.continuous ha hb hu hQ hδ hδ' (t-h) p r W c u t d
  have hz := bounded_profileValue hf hσ.continuous ha hb hu hQ hδ hδ' (t-v) p r W c u t d
  refine bridge_linear hμ hU hp hp' hq hτ hy
    (profileValue_translation hf hσ.continuous ha hb hu hQ hδ hδ' hU
      (by linarith only [hp']) hv h r W c u t d)
    hz (profileValue_before hv U C p h r f σ Q δ W c u t d) (fun w => ?_)
  exact blockEnergy_le (by positivity)
    (profileIncrement_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh u d w) _

end FPP3
