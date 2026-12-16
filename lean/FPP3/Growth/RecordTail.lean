module

public import FPP3.Slow.NormalizedSlow
import Mathlib.Tactic.Linarith

/-!
# A lower tail independent of the metric at high records
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d t u A K ρ α : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem common_record_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (H : ℝ) :
    ∃ p : ℝ, 0 < p ∧ ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      p < unitTail ν H := by
  obtain ⟨K,α,_,_,hh⟩ := slow_confined_tail hρ (by linarith only [hr])
  obtain ⟨t,ht,he⟩ := ((eventually_ge_atTop H).and hh).exists
  have hp := Real.exp_pos (-K*t^α)
  refine ⟨_,half_pos hp,?_⟩
  intro ν hν
  exact (half_lt_self hp).trans_le ((he _ hν.record).trans
    ((unitTail_confined hν.scaled _ _).trans (unitTail_antitone _ ht)))

theorem common_tail_frequently (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    {L : ℕ → ℝ} {M : SlowParameters} (h : SlowRecords μ (axialError f σ) M L)
    {H p : ℝ} (hp : 0 < p)
    (htail : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν (slowIndex M) →
      p < unitTail ν (H+1)) :
    ∃ᶠ j in atTop,
      p < μ.real (quickTrip f σ 0 (L j • e₁) (L j-H*slowScale M j (L j))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨φ,ν,hφ,hν,hb'⟩ := slow_base_limit hμ hrad hf hσ ha hb hX h hf₀ hm
  by_contra hn
  have hh : (ν : Measure RationalField).real (belowOrigin unitStep (-H)) ≤ p := by
    refine slow_rational_open_real hμ hf hσ ha hb hφ hν (belowOrigin_open _ _) hp.le ?_
    filter_upwards [not_frequently.mp hn] with j hj
    exact (measureReal_mono (slowRational_fast_start hf hσ hb h.envelope j H)).trans (le_of_not_gt hj)
  refine (htail ν hb').not_ge ((measureReal_mono ?_).trans hh)
  intro X hx
  change rationalOrigin unitStep X ≤ -(H+1) at hx
  change rationalOrigin unitStep X < -H
  linarith only [hx]

end FPP3
