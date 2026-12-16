module

public import FPP3.Slow.LongLaw

/-!
# A high record cannot be a past maximum on the entire critical window
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d t u A C K D ρ : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem no_power_peak {β : ℝ} (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (hno : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      (∀ i, 1 ≤ D * stepSize i → stepSize i ≤ 1 →
        IsOs (ν : Measure RationalField) 1 ((stepSize i)^β)
          (fun X => |rationalOrigin i X|)) → False) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ u, PowerRecord (axisRadius μ f σ) ρ u →
      B ≤ powerRatio (axisRadius μ f σ) ρ u →
      ¬ ∀ t, t ≤ u → u ≤ D*t → powerRatio (axisRadius μ f σ) β t ≤
        powerRatio (axisRadius μ f σ) β u := by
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
    i (Real.rpow_pos_of_pos hs _) ?_
  filter_upwards with j
  have hl := zero_lt_one.trans_le (hL j).1
  have hj := hF j _ (mul_le_of_le_one_left hl.le hu)
    (by rw [← mul_assoc]; exact le_mul_of_one_le_left hl.le hi)
  have he := powerRatio_step (K := 1) hs hl (by simpa only [one_mul] using hj)
  rw [one_mul] at he
  rw [axisParameters_scale ρ C (hL j).1]
  exact ((axisRadius_le_iff hf hσ ha hb (mul_pos hs hl).le).mp he).2

end FPP3
