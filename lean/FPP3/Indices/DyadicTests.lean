module

public import FPP3.Indices.FixedRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A different dyadic window may be used for each subsequential law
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

variable {F : ℝ → ℝ}

noncomputable def dyadicSlope (B : ProbabilityMeasure RealField → ℝ → ℝ)
    (ν : ProbabilityMeasure RealField) (n : ℕ) : ℝ :=
  log (B ν (2^n)) / log ((2:ℝ)^n)

theorem LimitRatios.dyadic (h : LimitRatios V F B)
    (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hs : SharpSlope (fun x => d * logProfile F x) (d*κ)) (q : ℝ) :
    d*κ < q ↔ ∀ ν, IsScalingLimit V ν →
      ∃ n : ℕ, 0 < n ∧ d * dyadicSlope B ν n < q := by
  have hp (n : ℕ) (hn : 0 < n) : 1 < (2:ℝ)^n := one_lt_pow₀ (by norm_num) hn.ne'
  constructor
  · intro hq
    obtain ⟨b,hb,hb'⟩ := exists_between hq
    obtain ⟨C,hC,hh⟩ := h.log_bound (hs.1 b hb)
    have ht := tendsto_log_atTop.comp
      (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2))
    have hg := ht.const_mul_atTop (sub_pos.mpr hb')
    obtain ⟨n,hn,he⟩ := ((eventually_gt_atTop 0).and
      (hg.eventually (eventually_gt_atTop C))).exists
    change C < (q-b) * log ((2:ℝ)^n) at he
    intro ν hν
    refine ⟨n,hn,?_⟩
    rw [dyadicSlope,← mul_div_assoc,div_lt_iff₀ (log_pos (hp n hn))]
    exact (hh _ (hp n hn).le ν hν).trans_lt (by linarith only [he])
  intro hw
  obtain ⟨ν,hν,hb⟩ := h.support hl hs
  obtain ⟨n,hn,hn'⟩ := hw ν hν
  rw [dyadicSlope,← mul_div_assoc,div_lt_iff₀ (log_pos (hp n hn))] at hn'
  have hh := (hb _ (hp n hn).le).trans_lt hn'
  rwa [← mul_assoc,mul_lt_mul_iff_left₀ (log_pos (hp n hn))] at hh

def DyadicTests (V : ℝ → ProbabilityMeasure RealField)
    (Y : ProbabilityMeasure RealField → ℕ → ℝ) (lo hi : ℝ) : Prop :=
  (∀ a, a < lo ↔ ∀ ν, IsScalingLimit V ν → ∃ n, 0 < n ∧ a < Y ν n) ∧
  ∀ b, hi < b ↔ ∀ ν, IsScalingLimit V ν → ∃ n, 0 < n ∧ Y ν n < b

theorem LimitRatios.dyadic_tests (h : LimitRatios V F B)
    (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (lo hi : ℝ)
    (hlo : SharpSlope (fun x => -logProfile F x) (-lo))
    (hhi : SharpSlope (logProfile F) hi) : DyadicTests V (dyadicSlope B) lo hi := by
  have hn : SharpSlope (fun x => (-1:ℝ) * logProfile F x) ((-1)*lo) := by
    simpa only [neg_one_mul] using hlo
  have hp : SharpSlope (fun x => (1:ℝ) * logProfile F x) (1*hi) := by
    simpa only [one_mul] using hhi
  constructor
  · intro a
    simpa only [neg_one_mul,neg_lt_neg_iff] using h.dyadic hl hn (-a)
  intro b
  simpa only [one_mul] using h.dyadic hl hp b

end FPP3
