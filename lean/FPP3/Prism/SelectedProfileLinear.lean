module

public import FPP3.Prism.SelectedLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The selected normalized price increment at one plane and scale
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


theorem bounded_profileIncrement_regional (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (p v h r W c u t : ℝ) (d : CrossingRecord N J) :
    @BoundedTest _ ((crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ)))
      (Function.uncurry (profileIncrement U C p v h r f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  refine ⟨regional_profileIncrement hf hσ ha hb hu p v h r Q δ W c u t d,?_⟩
  let M := |1/√(p*r)| * (|-Q*log 4| + |-Q*log δ|)
  refine ⟨M+M,by unfold M; positivity,fun z => ?_⟩
  exact (abs_sub _ _).trans (add_le_add
    (profileValue_bound hf hσ ha hb U C (t+10) (t-h) p r hQ hδ hδ' W c u t d z.1 z.2)
    (profileValue_bound hf hσ ha hb U C (t+10) (t-v) p r hQ hδ hδ' W c u t d z.1 z.2))

theorem selected_profile_linear (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (hp' : p ≤ 1/2) (hτ : 0 < τ)
    {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hy : ∀ d, MeasurableSet {w | Y w = d})
    (u t : ℝ) :
    |(∫ z, blockLossPair (ageStrip C t v h) τ (selectedProfile U C (t+10) p Y (profileIncrement U C p v h r f σ Q δ W c u t)) z ∂μ.prod (normalVector ι))| ≤
      2/τ^2 * linearCharge ((π/2)^2*(16*stripEnergy f a b c D 1)) (bridgeScale p^2)
        (p * recordDriftEnergy μ (planePast 1 (1*t+12)) Y U C (t+10) p (ageStrip C t v h))
        (∫ z, blockSecondMoment (ageStrip C t v h) (selectedProfile U C (t+10) p Y (profileIncrement U C p v h r f σ Q δ W c u t)) z ∂μ.prod (normalVector ι)) := by
  exact selected_linear (S := (planePast 1 (1*t+12))) hμ hU hp.le (by linarith only [hp'])
    (cut_observed (t := t) hu le_rfl p) hy
    (bounded_profileIncrement_regional hf hσ.continuous ha hb hu hQ hδ hδ' p v h r W c u t)
    (fun d hq => profile_linear hμ hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh hp' hq hτ u t d)

end FPP3
