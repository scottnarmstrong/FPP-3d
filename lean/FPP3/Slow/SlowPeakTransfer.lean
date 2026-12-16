module

public import FPP3.Slow.PeakProbability
public import FPP3.Slow.SlowRate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fast lower tails rule out comparable peaks of unbounded normalized height
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem slow_fast_frequently (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    {L : ℕ → ℝ} {M : SlowParameters} (h : SlowRecords μ (axialError f σ) M L)
    (H : ℝ) :
    ∃ p : ℝ, 0 < p ∧ ∃ᶠ j in atTop,
      p < μ.real (quickTrip f σ 0 (L j • e₁) (L j-H*slowScale M j (L j))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨φ,ν,hφ,hν,hb'⟩ := slow_base_limit hμ hrad hf hσ ha hb hX h hf₀ hm
  have hp := hb'.record.tail_positive h.1.1 (by linarith only [h.1.2.1]) (H+1)
  refine ⟨_,half_pos hp,?_⟩
  by_contra hn
  have hh : (ν : Measure RationalField).real (belowOrigin unitStep (-H)) ≤ unitTail ν (H+1)/2 := by
    refine slow_rational_open_real hμ hf hσ ha hb hφ hν (belowOrigin_open _ _) (half_pos hp).le ?_
    filter_upwards [not_frequently.mp hn] with j hj
    exact (measureReal_mono (slowRational_fast_start hf hσ hb h.envelope j H)).trans (le_of_not_gt hj)
  refine (half_lt_self hp).not_ge ((measureReal_mono ?_).trans hh)
  intro X hx
  change rationalOrigin unitStep X ≤ -(H+1) at hx
  change rationalOrigin unitStep X < -H
  linarith only [hx]

theorem slow_peaks_incompatible (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (hρα : ρ ≤ α) (hK : 0 < K) (hD : 1 ≤ D)
    {L N : ℕ → ℝ} (hL : ∀ j, PowerRecord (axisRadius μ f σ) α (L j))
    (hA : ∀ j, peakThreshold C j ≤ powerRatio (axisRadius μ f σ) α (L j))
    (hl : ∀ j, L j ≤ N j) (hn : ∀ j, N j < D*L j)
    (hbad : ∀ j, axisFluctuation μ id f σ (N j) ≤ K*(N j)^α)
    (hmax : ∀ j, ∀ t ∈ Icc 1 (N j),
      powerRatio (axisRadius μ f σ) α t ≤ powerRatio (axisRadius μ f σ) α (L j)) : False := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let Q := axisRadius μ f σ
  have hp (j) : 1 ≤ Q (L j) := axisRadius_one hf hσ ha hb (zero_le_one.trans (hL j).1)
  have he (j) := (hA j).trans (powerRatio_lower (hp j) (hL j).1 hρα)
  have hh := slow_records_of_peaks hf hσ ha hb hρ hr hC hbase
    (fun j => (hL j).weaken (hp j) hρα)
    (fun j => (peakThreshold_gt C j).trans_le (he j))
    (fun j => (le_max_right _ _).trans (he j))
  obtain ⟨p,hp',hf'⟩ := slow_fast_frequently hμ hrad hf hσ ha hb hX hf₀ hm hh
    (fillingAllowance b D α+1)
  have hsq : Tendsto (fun j => (peakThreshold C j)^2) atTop atTop := by
    refine tendsto_atTop_mono (fun j => ?_) (peakThreshold_grows C)
    have hp := peakThreshold_gt C j
    rw [sq]
    exact le_mul_of_one_le_left (zero_lt_one.trans hp).le hp.le
  have ht := hsq.const_div_atTop (2*(K*D^α)^2)
  obtain ⟨j,hj,hj'⟩ := (hf'.and_eventually (ht.eventually (gt_mem_nhds hp'))).exists
  rw [axisParameters_scale ρ C (hL j).1] at hj
  exact hj.not_ge ((failing_peak_upper hμ hrad hf hσ ha hb hX hf₀ hm (hρ.trans_le hρα).le
    hK hD (zero_lt_one.trans (peakThreshold_gt C j)) (hL j).1 (hl j) (hn j)
      (hA j) (hmax j) (hbad j)).trans (le_of_lt hj'))

end FPP3
