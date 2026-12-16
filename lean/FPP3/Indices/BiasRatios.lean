module

public import FPP3.Indices.PowerTests
public import FPP3.Indices.TransferSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The same tests using only the mean errors
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

noncomputable def biasRatio (ν : ProbabilityMeasure RealField) (t : ℝ) : ℝ :=
  limitBias ν t / limitBias ν 1

theorem ProfileBounds.bias_pos (h : ProfileBounds ν c c₀ c₁ α β)
    (hc₁ : 0 < c₁) (ht : 0 < t) : 0 < limitBias ν t := by
  obtain ⟨hp,_,_,hl,_⟩ := h.2 t ht
  rw [limitBias,dite_eq_left ht]
  exact pos_of_mul_pos_right ((mul_pos hc₁ hp).trans_le hl) (Real.sqrt_nonneg _)

theorem ProfileBounds.bias_window (h : ProfileBounds ν c c₀ c₁ α β)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    limitBias ν 1 ∈ Ioo (c₁/(2*√2)) (3/c₀) := by
  obtain ⟨_,_,_,hl,hu,_⟩ := h.2 1 zero_lt_one
  have he : fieldFluctuation ν zero_lt_one = 1 := by rw [fieldFluctuation,h.1,sqrt_one]
  rw [he,mul_one] at hl hu
  rw [limitBias,dite_eq_left zero_lt_one,mem_Ioo,div_lt_iff₀ (by positivity),lt_div_iff₀ hc₀]
  exact ⟨by linarith only [hl,hc₁],by linarith only [hu]⟩

theorem SpaceTimeLimits.bias_window (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    ∀ᶠ n in atTop, m n / A n ∈ Ioo (c₁/(2*√2)) (3/c₀) := by
  by_contra hbad
  rw [eventually_atTop] at hbad
  push Not at hbad
  choose L hL hx using fun n : ℕ => hbad (n:ℝ)
  have ht := tendsto_atTop_mono hL tendsto_natCast_atTop_atTop
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 _ ht
  obtain ⟨hb,hlim,_⟩ := h.2.2 (L ∘ τ) Q (ht.comp hτ.tendsto_atTop) hQ
  have hw := hb.bias_window hc₀ hc₁
  rw [limitBias,dite_eq_left zero_lt_one] at hw
  obtain ⟨j,hj⟩ := ((hlim 1 zero_lt_one).2.eventually (isOpen_Ioo.mem_nhds hw)).exists
  exact hx (τ j) (by simpa only [mem_Ioo,one_mul,Function.comp_apply] using hj)

theorem SpaceTimeLimits.bias_ratios (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    LimitRatios V m biasRatio := by
  constructor
  · filter_upwards [h.bias_window hc₀ hc₁,eventually_ge_atTop T] with t ht ht'
    have he : 0 < m t / A t := lt_trans (by positivity) ht.1
    simpa only [zero_mul] using (lt_div_iff₀ (hp.positive ht')).mp he
  intro L Q hL hQ t ht
  obtain ⟨hb,hlim,_⟩ := h.2.2 L Q hL hQ
  have h₁ := hb.bias_pos hc₁ zero_lt_one
  refine ⟨div_pos (hb.bias_pos hc₁ ht) h₁,?_⟩
  rw [biasRatio,limitBias,limitBias,dite_eq_left ht,dite_eq_left zero_lt_one]
  rw [limitBias,dite_eq_left zero_lt_one] at h₁
  refine ((hlim t ht).2.div (hlim 1 zero_lt_one).2 h₁.ne').congr' ?_
  filter_upwards [hL.eventually (eventually_ge_atTop T)] with j hj
  rw [Pi.div_apply,one_mul,div_div_div_cancel_right₀ (hp.positive hj).ne']

theorem SpaceTimeLimits.bias_tests (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    PowerTests V biasRatio (lowerIndex A) (upperIndex A) := by
  obtain ⟨_,hl,hu⟩ := hp.sharp hT hc
  obtain ⟨D,hD,he⟩ := log_profile_difference (h.ratios hp).1
    (by positivity) (h.bias_window hc₀ hc₁)
  refine (h.bias_ratios hp hc₀ hc₁).tests h _ _ (hl.transfer hD ?_) (hu.transfer hD he)
  filter_upwards [he] with x hx
  rwa [neg_sub_neg,abs_sub_comm]

end FPP3
