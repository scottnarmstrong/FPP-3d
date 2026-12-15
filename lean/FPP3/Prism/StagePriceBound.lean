module

public import FPP3.Prism.StageInitial
public import FPP3.Prism.StageBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restoring the original order of the two observations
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
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {β : Finset ι}
    {L : ℝ}

theorem stagePrice_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hp' : p ≤ 1) (hle : s ≤ p) (hs' : s < 1)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (he : p*ρ = s)
    (hr : W ≤ 4*r) (hv : r ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (hR : 0 < R)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (n : ℝ) (m : ℕ) (u : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    heatEnergy (driftStrip C t n h r m) (1-ρ)
      (profileRemainder U C p v h r f σ Q δ W c u t d z.1) z.2 ≤
      3*(R/r)*(stageSlope U C (t+10) (t-h) p s R q F (driftStrip C t n h r m) f σ Q δ W c u t d (stageSwitch U C (t+10) p s z) +
        stageSlope U C (t+10) (t-v) p s R q F (driftStrip C t n v r m) f σ Q δ W c u t d (stageSwitch U C (t+10) p s z) +
        stageSlope U C (t+10) (t-h) p p R q F (driftStrip C t n h r m) f σ Q δ W c u t d (z.1,0) +
        (∑ i ∈ driftStrip C t n h r m, (bridgeMarks U C (t+10) s q F (stageSwitch U C (t+10) p s z).1 i - bridgeMarks U C (t+10) p q F z.1 i)^2)) := by
  have hx := stageSwitch_energy (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hρ hρ' he hr hv hv' hh
    hR n m u d (stageSwitch U C (t+10) p s z)
    (bridgeMarks U C (t+10) s q F (stageSwitch U C (t+10) p s z).1)
    (bridgeMarks U C (t+10) p q F z.1)
  rw [stageSwitch_involution hU C (t+10) hp' hle hs'] at hx
  rw [← stageSlope_initial U C (t+10) (t-h) p R q F (driftStrip C t n h r m)
    f σ Q δ W c u t d z]
  exact hx

theorem initialSlope_integral
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p R : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) (β : Finset ι)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    (∫ z, bridgeLikelihood U C A p q z.1 * stageSlope U C A B p p R q F β f σ Q δ W c u t d (z.1,0) ∂(μ.prod (normalVector ι))) =
      atomSlope μ U C A B p p R q F β f σ Q δ W c u t d := by
  unfold atomSlope
  refine integral_congr_ae (ae_of_all _ fun z => ?_)
  exact congrArg (fun r => bridgeLikelihood U C A p q z.1 * r)
    (stageSlope_initial U C A B p R q F β f σ Q δ W c u t d z).symm

end FPP3
