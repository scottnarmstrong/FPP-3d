module

public import FPP3.Slow.SlowPeakTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extraction under a normalized failure of the lower power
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

theorem axisRadius_grows [IsProbabilityMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hερ : ρ < ε) (hK : 0 < K)
    (hε : ∀ᶠ n : ℝ in atTop, K*n^ε ≤ axisFluctuation μ id f σ n) :
    Tendsto (powerRatio (axisRadius μ f σ) ρ) atTop atTop := by
  have ht := Tendsto.const_mul_atTop (by positivity : 0 < K/√2)
    (tendsto_rpow_atTop (sub_pos.mpr hερ))
  refine tendsto_atTop_mono' atTop ?_ ht
  filter_upwards [hε,eventually_gt_atTop (0:ℝ)] with n hn hn'
  have he := hn.trans (axisFluctuation_le_radius hf hσ ha hb hn'.le)
  change K/√2 * n^(ε-ρ) ≤ axisRadius μ f σ n / n^ρ
  rw [Real.rpow_sub hn',← mul_div_assoc]
  refine div_le_div_of_nonneg_right ?_ (by positivity)
  rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity),mul_comm _ (√2)]
  exact he

theorem normalized_slow_law (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hC : 0 < C) (hbase : ∀ t : ℝ, 1 ≤ t →
      braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (hK : 0 < K) (hε : 0 < ε)
    (hlower : ∀ᶠ n : ℝ in atTop, K*n^ε ≤ axisFluctuation μ id f σ n)
    (hbad : ∀ N : ℝ, 1 ≤ N → ∃ n, N ≤ n ∧ axisFluctuation μ id f σ n ≤ K*n^((50:ℝ)/1099)) :
    ∃ (ρ : ℝ) (ν : ProbabilityMeasure RationalField), 0 < ρ ∧ ρ ≤ 1/100 ∧ SlowLaw ν ρ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let ρ := min (ε/2) (1/100)
  have hρ : 0 < ρ := lt_min (half_pos hε) (by norm_num)
  have hr : ρ ≤ 1/100 := min_le_right _ _
  have hα : ρ ≤ 50/1099 := by linarith only [hr]
  have hερ : ρ < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  have ht := axisRadius_grows hf hσ ha hb hερ hK hlower
  have h : LongRecords (axisRadius μ f σ) ρ ((50:ℝ)/1099) := by
    by_contra hn
    obtain ⟨D,hD,hh⟩ := power_peak_near_subsequence
      (axisRadius_continuous hf hσ ha hb)
      (fun _ h => axisRadius_one hf hσ ha hb (zero_le_one.trans h)) hα ht hbad hn
    choose L N hL hA hl hn' hb' hmax using
      fun j => hh _ (le_max_left D (peakThreshold C j))
    exact slow_peaks_incompatible hμ hrad hf hσ ha hb hX hf₀ hm hρ hr hC hbase hα hK hD hL
      (fun j => (le_max_right _ _).trans (hA j)) hl hn' hb' hmax
  obtain ⟨ν,hν⟩ := slow_law_of_long hμ hrad hf hσ ha hb hX hf₀ hm hρ hr hC hbase h
  exact ⟨ρ,ν,hρ,hr,hν⟩

end FPP3
