module

public import FPP3.Indices.ProfileSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A strict test at one time ratio for each growth index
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

theorem LimitRatios.positive (h : LimitRatios V F B) (hν : IsScalingLimit V ν) (ht : 0 < t) :
    0 < B ν t := by
  obtain ⟨L,hL,hν⟩ := hν
  exact (h.2 L _ hL hν t ht).1

theorem LimitRatios.log_bound (h : LimitRatios V F B)
    (hs : HasUpperSlope (fun x => d * logProfile F x) b) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℝ, 1 ≤ t →
      ∀ ν, IsScalingLimit V ν → d * log (B ν t) ≤ b * log t + C := by
  obtain ⟨S,C,hC,hb⟩ := hs
  refine ⟨C,hC,?_⟩
  rintro t ht ν ⟨L,hL,hν⟩
  have ht' := zero_lt_one.trans_le ht
  obtain ⟨hp,hq⟩ := h.2 L ν hL hν t ht'
  refine le_of_tendsto ((hq.log hp.ne').const_mul d) ?_
  have hL' := Tendsto.const_mul_atTop ht' hL
  filter_upwards [hL.eventually h.1,hL'.eventually h.1,hL.eventually (eventually_gt_atTop 0),
    (tendsto_log_atTop.comp hL).eventually (eventually_ge_atTop S)] with j h₁ h₂ hj hj'
  have hh := hb (log (L j)) (log (L j) + log t) hj'
    (le_add_of_nonneg_right (log_nonneg ht))
  rw [log_div h₂.ne' h₁.ne',mul_sub]
  simpa only [logProfile,exp_add,exp_log ht',exp_log hj,mul_comm (L j) t,add_sub_cancel_left] using hh

/-- Strict separation from the index is equivalent to a strict inequality
at a single ratio common to all limiting laws. This uses a power without
a multiplicative constant. -/
theorem LimitRatios.test (h : LimitRatios V F B)
    (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hs : SharpSlope (fun x => d * logProfile F x) (d*κ)) (q : ℝ) :
    d*κ < q ↔ ∃ t : ℝ, 1 < t ∧
      ∀ ν, IsScalingLimit V ν → d * log (B ν t) < q * log t := by
  constructor
  · intro hq
    obtain ⟨b,hb,hb'⟩ := exists_between hq
    obtain ⟨C,hC,hh⟩ := h.log_bound (hs.1 b hb)
    have hgap := sub_pos.mpr hb'
    let x := C/(q-b)+1
    have hx : 0 < x := by unfold x; positivity
    have he : C < (q-b)*x := by
      unfold x
      rw [mul_add,mul_div_cancel₀ _ hgap.ne',mul_one]
      linarith only [hgap]
    have ht := one_lt_exp_iff.mpr hx
    refine ⟨exp x,ht,fun ν hν => (hh _ ht.le ν hν).trans_lt ?_⟩
    rw [log_exp]
    linarith only [he]
  rintro ⟨t,ht,hw⟩
  obtain ⟨ν,hν,hb⟩ := h.support hl hs
  have hh := (hb _ ht.le).trans_lt (hw ν hν)
  rwa [← mul_assoc,mul_lt_mul_iff_left₀ (log_pos ht)] at hh

end FPP3
