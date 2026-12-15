module

public import FPP3.Prism.StagePriceBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bound for the expected heat energy weighted by one record atom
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

theorem stagePrice_integral (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hp' : p ≤ 1) (hle : s ≤ p) (hs : 0 < s) (hs' : s < 1)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (he : p*ρ = s)
    (hr : W ≤ 4*r) (hv : r ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (hR : 0 < R)
    (hq : UnitLikelihood q) (hF : Measurable F) (hL : 0 ≤ L) (hF' : ∀ w i, |F w i| ≤ L)
    (n : ℝ) (m : ℕ) (u : ℝ) (d : CrossingRecord N J) :
    (∫ z, stageWeight U C (t+10) p s q z *
      heatEnergy (driftStrip C t n h r m) (1-ρ)
      (profileRemainder U C p v h r f σ Q δ W c u t d z.1) z.2 ∂(μ.prod (normalVector ι))) ≤
      3*(R/r)*(atomSlope μ U C (t+10) (t-h) p s R q F (driftStrip C t n h r m) f σ Q δ W c u t d +
        atomSlope μ U C (t+10) (t-v) p s R q F (driftStrip C t n v r m) f σ Q δ W c u t d +
        atomSlope μ U C (t+10) (t-h) p p R q F (driftStrip C t n h r m) f σ Q δ W c u t d +
        (∑ i ∈ driftStrip C t n h r m, markIncrement μ U C (t+10) p s q (fun w => F w i))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hh1 := measurable_stageSlope hf hσ.continuous ha hb hu (show t+10 ≤ t+10 from le_rfl) hq hF
    (driftStrip C t n h r m) (t-h) p s R Q δ W c u d
  have hi1 := stageSlope_integrable (μ := μ) hf hσ.continuous ha hb hu (show t+10 ≤ t+10 from le_rfl) hQ hδ hδ' hq hF hL hF'
    (driftStrip C t n h r m) (t-h) p s R W c u d
  have hh2 := measurable_stageSlope hf hσ.continuous ha hb hu (show t+10 ≤ t+10 from le_rfl) hq hF
    (driftStrip C t n v r m) (t-v) p s R Q δ W c u d
  have hi2 := stageSlope_integrable (μ := μ) hf hσ.continuous ha hb hu (show t+10 ≤ t+10 from le_rfl) hQ hδ hδ' hq hF hL hF'
    (driftStrip C t n v r m) (t-v) p s R W c u d
  have hi3 := initialSlope_integrable (μ := μ) hf hσ.continuous ha hb hu (show t+10 ≤ t+10 from le_rfl) hQ hδ hδ' hq hF hL hF'
    (driftStrip C t n h r m) (t-h) p R W c u d
  have hi4 := stageMarks_integrable (μ := μ) U C (t+10) p s hq hF hL hF' (driftStrip C t n h r m)
  have hx := stageWeight_bound hμ hU C (t+10) hp hp' hle hs hs' hq hh1 hi1 hh2 hi2 hi3 hi4
    (X := fun z => heatEnergy (driftStrip C t n h r m) (1-ρ)
      (profileRemainder U C p v h r f σ Q δ W c u t d z.1) z.2) (fun z => heatEnergy_nonneg _ _ _ _)
    (stagePrice_bound hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hp' hle hs' hρ hρ' he hr hv hv' hh hR q F n m u d)
  rw [initialSlope_integral,stageMarks_integral U C (t+10) p s hq hF hL hF'] at hx
  exact hx

end FPP3
