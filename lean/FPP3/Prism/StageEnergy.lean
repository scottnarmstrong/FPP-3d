module

public import FPP3.Prism.StageHeat
public import FPP3.Prism.ProfileSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise comparison of the two-scale nonlinear heat energy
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

theorem driftStrip_earlier {i : ι} (hi : i ∈ driftStrip C t n h r m)
    (hj : i ∉ ageStrip C t v h) : i ∈ driftStrip C t n v r m := by
  obtain ⟨hl,hu⟩ := mem_ageStrip.mp hi
  refine mem_ageStrip.mpr ⟨hl,?_⟩
  unfold driftTop at hu ⊢
  split_ifs at hu ⊢
  · exact lt_of_not_ge fun hv => hj (mem_ageStrip.mpr ⟨hv,hu⟩)
  exact hu

theorem stageSwitch_energy (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (he : p*ρ = s)
    (hr : W ≤ 4*r) (hv : r ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (hR : 0 < R) (n : ℝ) (m : ℕ) (u : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) (Y Z : ι → ℝ) :
    heatEnergy (driftStrip C t n h r m) (1-ρ)
      (profileRemainder U C p v h r f σ Q δ W c u t d (stageSwitch U C (t+10) p s z).1) (stageSwitch U C (t+10) p s z).2 ≤
      3*(R/r)*(slopeError (driftStrip C t n h r m) (unitFinePrice U C (t+10) (t-h) p s R f σ Q δ W c u t d z) Y+
        slopeError (driftStrip C t n v r m) (unitFinePrice U C (t+10) (t-v) p s R f σ Q δ W c u t d z) Y+
        slopeError (driftStrip C t n h r m) (unitFinePrice U C (t+10) (t-h) p p R f σ Q δ W c u t d (stageSwitch U C (t+10) p s z)) Z+
        ∑ i ∈ driftStrip C t n h r m, (Y i-Z i)^2) := by
  have hr' : 0 < r := by linarith only [hW,hr]
  have hv0 := hr'.le.trans hv
  have hl := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hh1 := profileValue_lip (t := t) (B := t-h) (A := t+10) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp
    (by linarith only [hv0,hv']) hr (by linarith only [hh]) u d (stageSwitch U C (t+10) p s z).1
  have hh2 := profileValue_lip (t := t) (B := t-v) (A := t+10) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp
    (by linarith only [hv0]) hr (by linarith only [hv',hh]) u d (stageSwitch U C (t+10) p s z).1
  have hj : ∀ i ∈ ageStrip C t v h, i ∉ (↑(ageStrip C t (-10) v) : Set ι) :=
    fun _ hi hi' => (mem_ageStrip.mp hi).1.not_gt (mem_ageStrip.mp hi').2
  have hz := heatEnergy_proxy (z := (stageSwitch U C (t+10) p s z).2)
    (by positivity) hh1 (sub_nonneg.mpr hρ') (sub_lt_self _ hρ)
    (by positivity) hh2
    (profileValue_depends hv0 U C p r f σ Q δ W c u t d (stageSwitch U C (t+10) p s z).1) hj
    (B := driftStrip C t n h r m) (D := driftStrip C t n v r m)
    (fun _ hi hn => driftStrip_earlier hi hn)
    (fun i _ => stageSwitch_response U C (t+10) (t-h) hp hρ he hr' hR
      f σ Q δ W c u t d z i)
    (fun i _ => stageSwitch_response U C (t+10) (t-v) hp hρ he hr' hR
      f σ Q δ W c u t d z i)
    (fun i _ => stageSwitch_initial U C (t+10) (t-h) hp hr' hR
      f σ Q δ W c u t d (stageSwitch U C (t+10) p s z) i) Y Z
  rw [sq_sqrt (by positivity)] at hz
  exact hz

end FPP3
