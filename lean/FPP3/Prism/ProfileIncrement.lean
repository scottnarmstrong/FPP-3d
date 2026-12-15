module

public import FPP3.Prism.BlockMeasurable
public import FPP3.Prism.BlockOrthogonal
public import FPP3.Prism.ScaledHeatTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The actual strip increment and its linear projection in the fresh experiment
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
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}

noncomputable def profileIncrement (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (p v h r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) : ℝ :=
  profileValue U C (t+10) (t-h) p r f σ Q δ W c u t d w x -
    profileValue U C (t+10) (t-v) p r f σ Q δ W c u t d w x

noncomputable def profileRemainder (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (p v h r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : WhiteNoiseConfig (Pt 2)) :=
  blockRemainder (ageStrip C t v h) (profileIncrement U C p v h r f σ Q δ W c u t d w)

noncomputable def profileLinear (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (p v h r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : WhiteNoiseConfig (Pt 2)) :=
  blockLinear (ageStrip C t v h) (profileIncrement U C p v h r f σ Q δ W c u t d w)

noncomputable def profileEnergy (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (p v h r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : WhiteNoiseConfig (Pt 2)) :=
  blockEnergy (ageStrip C t v h) (profileIncrement U C p v h r f σ Q δ W c u t d w)

theorem profileIncrement_reference (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (p v h r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : WhiteNoiseConfig (Pt 2)) :
    profileIncrement U C p v h r f σ Q δ W c u t d w =
    referenceChange U C p (t+10) (t-v) (t-h) (√(p*r)) f σ Q δ W c u t d
      (observedCenter U C p (t+10) w) := by
  funext x
  rw [profileIncrement,profileValue,profileValue,referenceChange]
  ring

theorem profileIncrement_lip (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (16*stripEnergy f a b c D 1) (profileIncrement U C p v h r f σ Q δ W c u t d w) := by
  have hh1 := profileValue_lip (t := t) (B := t-h) (A := t+10) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp
    (by linarith only [hv,hv']) hr (by linarith only [hh]) u d w
  have hh2 := profileValue_lip (t := t) (B := t-v) (A := t+10) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp
    (by linarith only [hv]) hr (by linarith only [hv',hh]) u d w
  have he := euclideanLipSq_sub hh1 hh2
  rw [show 2*(4*stripEnergy f a b c D 1+4*stripEnergy f a b c D 1) = 16*stripEnergy f a b c D 1 by ring] at he
  exact he

theorem profileRemainder_lip (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (2*(16*stripEnergy f a b c D 1+(π/2)^2*(16*stripEnergy f a b c D 1))) (profileRemainder U C p v h r f σ Q δ W c u t d w) := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact blockRemainder_lip (by positivity)
    (profileIncrement_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh u d w) _

end FPP3
