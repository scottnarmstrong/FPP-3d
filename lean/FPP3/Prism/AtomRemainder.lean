module

public import FPP3.Prism.WindowHeatIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The nonlinear heat estimate at one crossing record atom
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

theorem profileRemainder_atom (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : (rowRadius n j k : ℝ) ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*(rowRadius n j k : ℝ))
    (hm : m ≤ youngLevel n) (hs : SquareTilt (remainderBound (stripEnergy f a b c D 1)) θ)
    (hq : UnitLikelihood q) (hF : Measurable F) (hL : 0 ≤ L) (hF' : ∀ w i, |F w i| ≤ L)
    {l : ℕ} (hl : 0 < l) (u : ℝ) (d : CrossingRecord N J) :
    (∫ w, bridgeLikelihood U C (t+10) (exposureVariance k) q w *
      heatMoment (driftStrip C t n h (rowRadius n j k) m) l (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t d w) ∂μ) ≤
      6 * exposureVariance m *
        (atomSlope μ U C (t+10) (t-h) (exposureVariance k) (exposureVariance (k+l)) (blockRadius n m j k) q F (driftStrip C t n h (rowRadius n j k) m) f σ Q δ W c u t d +
          atomSlope μ U C (t+10) (t-v) (exposureVariance k) (exposureVariance (k+l)) (blockRadius n m j k) q F (driftStrip C t n v (rowRadius n j k) m) f σ Q δ W c u t d +
          atomSlope μ U C (t+10) (t-h) (exposureVariance k) (exposureVariance k) (blockRadius n m j k) q F (driftStrip C t n h (rowRadius n j k) m) f σ Q δ W c u t d +
          (∑ i ∈ driftStrip C t n h (rowRadius n j k) m, markIncrement μ U C (t+10) (exposureVariance k) (exposureVariance (k+l)) q (fun w => F w i))) +
      2 * exposureVariance m * ((∫ w, weightedExposure (windowInformation U C (t+10) 1 q t n j k (m+l) w) ∂μ) / θ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨hp,hp'⟩ := exposureVariance_bounds k
  obtain ⟨hs',_⟩ := exposureVariance_bounds (k+l)
  obtain ⟨hρ,hρ'⟩ := exposureVariance_bounds l
  have hle := exposureVariance_antitone (Nat.le_add_right k l)
  have he := (exposureVariance_add k l).symm
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  have hR := blockRadius_pos n m j k
  have hx := stagePrice_integral (t := t) hμ hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hp' hle hs'
    (exposureVariance_lt_one (by omega)) hρ hρ' he hr hv hv' hh hR
    hq hF hL hF' n m u d
  have hn : 0 < (rowRadius n j k : ℝ) := by
    simpa [blockRadius] using blockRadius_pos n 0 j k
  have hz : blockRadius n m j k / (rowRadius n j k : ℝ) = exposureVariance m := by
    unfold blockRadius exposureVariance
    field_simp
  rw [hz] at hx
  refine (profileRemainder_weighted (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hsmall hv hv' hh hm hs hq hl u d).trans ?_
  refine add_le_add_left ?_ _
  exact (mul_le_mul_of_nonneg_left hx (by norm_num : (0:ℝ) ≤ 2)).trans_eq (by ring)

end FPP3
