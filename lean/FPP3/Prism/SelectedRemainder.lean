module

public import FPP3.Prism.AtomRemainder
public import FPP3.Prism.SelectedProfile
public import FPP3.Prism.RegionalVariation
public import FPP3.Prism.RecordSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The nonlinear heat estimate under the law of the selected crossing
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
variable {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}

theorem selectedRemainder_heat (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hv : (rowRadius n j k : ℝ) ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*(rowRadius n j k : ℝ))
    (hm : m ≤ youngLevel n) (hs : SquareTilt (remainderBound (stripEnergy f a b c D 1)) θ)
    (hy : ∀ d, MeasurableSet {w | Y w = d}) (hL : 0 ≤ L) (hF' : ∀ w i, |F w i| ≤ L)
    {l : ℕ} (hl : 0 < l) (u : ℝ) :
    meanHeatMoment (μ.prod (normalVector ι))
      (selectedProfile U C (t+10) (exposureVariance k) Y (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t))
      (driftStrip C t n h (rowRadius n j k) m) l ≤
      6 * exposureVariance m *
        ((recordSlopeError μ (normalVector ι) (planePast 1 (1*t+12)) Y U C (t+10) (exposureVariance (k+l))
          (driftStrip C t n h (rowRadius n j k) m) F
          (unitFinePrice U C (t+10) (t-h) (exposureVariance k) (exposureVariance (k+l)) (blockRadius n m j k) f σ Q δ W c u t)) +
        (recordSlopeError μ (normalVector ι) (planePast 1 (1*t+12)) Y U C (t+10) (exposureVariance (k+l))
          (driftStrip C t n v (rowRadius n j k) m) F
          (unitFinePrice U C (t+10) (t-v) (exposureVariance k) (exposureVariance (k+l)) (blockRadius n m j k) f σ Q δ W c u t)) +
        (recordSlopeError μ (normalVector ι) (planePast 1 (1*t+12)) Y U C (t+10) (exposureVariance k)
          (driftStrip C t n h (rowRadius n j k) m) F
          (unitFinePrice U C (t+10) (t-h) (exposureVariance k) (exposureVariance k) (blockRadius n m j k) f σ Q δ W c u t)) +
        recordVariation μ (planePast 1 (1*t+12)) Y U C (t+10) (exposureVariance k) (exposureVariance (k+l)) (driftStrip C t n h (rowRadius n j k) m) F) +
      2 * exposureVariance m * ((∑ d, ∫ w, weightedExposure (windowInformation U C (t+10) 1
        (recordLikelihood μ (crossingInfo 1 t 12) Y d) t n j k (m+l) w) ∂μ) / θ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨hp,hp'⟩ := exposureVariance_bounds k
  have hr := hsmall.trans (blockRadius_le n (youngLevel n) j k)
  have hr' : W ≤ 4*(rowRadius n j k : ℝ) := by linarith only [hW,hr]
  have hv₀ := (Nat.cast_nonneg (rowRadius n j k) : 0 ≤ (rowRadius n j k : ℝ)).trans hv
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hi := selectedProfile_heatMoment (F := (profileRemainder U C (exposureVariance k) v h (rowRadius n j k) f σ Q δ W c u t))
    hμ hU hp.le hp' (cut_observed hu (le_refl (t+10)) _) hy
    (regional_profileRemainder hf hσ.continuous ha hb hu _ _ _ _ _ _ _ _ _ _)
    (remainderCost_nonneg he)
    (profileRemainder_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr' hv₀ hv' hh u)
    (driftStrip C t n h (rowRadius n j k) m) l
  have hm' (d) : Measurable (recordMark μ (crossingInfo 1 t 12) Y d F) :=
    regional_recordMark.mono (crossingInfo_le 1 t 12) le_rfl
  have hx := Finset.sum_le_sum (s := Finset.univ) fun d _ =>
    profileRemainder_atom (t := t) hμ hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hsmall hv hv' hh hm hs
      (recordLikelihood_unit (P := μ) (D := Y) (crossingInfo_le 1 t 12) d) (hm' d) hL
      (fun w i => recordMark_bound i hL (fun x => hF' x i) w) hl u d
  simp only [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.sum_div] at hx
  exact hi.trans_le hx

end FPP3
