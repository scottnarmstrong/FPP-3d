module

public import FPP3.Slots.Exclusion
public import FPP3.Slow.LongLaw
import Mathlib.Tactic.Positivity

/-!
# Growth in a fixed window after a sufficiently large record
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d t u C D ρ : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem power_gain_in_window (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (hno : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ → ¬ FutureMoment ν D) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ u, PowerRecord (axisRadius μ f σ) ρ u →
      B ≤ powerRatio (axisRadius μ f σ) ρ u →
      ¬ ∀ t ∈ Icc u (D*u), powerRatio (axisRadius μ f σ) ((50:ℝ)/1099) t ≤
        2 * powerRatio (axisRadius μ f σ) ((50:ℝ)/1099) u := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  by_contra hb'
  push Not at hb'
  choose L hL hA hF using fun j => hb' _ (peakThreshold_gt C j).le
  have hh := slow_records_of_peaks hf hσ ha hb hρ hr hC hbase hL
    (fun j => (peakThreshold_gt C j).trans_le (hA j))
    (fun j => (le_max_right _ _).trans (hA j))
  obtain ⟨φ,ν,hφ,hν,hb''⟩ := slow_base_limit hμ hrad hf hσ ha hb hX hh hf₀ hm
  refine hno ν hb'' ?_
  intro i hi hu
  have hs := stepSize_pos i
  refine slow_axis_transfer hμ hrad hf hσ ha hb hX hh.envelope hφ hν hb''.stationary hb''.moments
    i (by positivity) (future_of_powerRatio hf hσ ha hb ρ C hi (fun j => (hL j).1) ?_)
  filter_upwards with j
  have hl := zero_le_one.trans (hL j).1
  exact hF j _ ⟨le_mul_of_one_le_left hl hi,mul_le_mul_of_nonneg_right hu hl⟩

end FPP3
