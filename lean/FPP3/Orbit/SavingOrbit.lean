module

public import FPP3.Orbit.SavingTests
public import FPP3.Orbit.CommonWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Logarithmic change of the midpoint saving under doubling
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

variable {F : ℝ → ℝ} {lo hi : ℝ}

noncomputable def zoomTwo (ν : ProbabilityMeasure RealField) : ProbabilityMeasure RealField :=
  zoomLaw ν (by norm_num : (0:ℝ) < 2)

noncomputable def savingChange (ν : ProbabilityMeasure RealField) (j : ℕ) : ℝ :=
  log (savingRatio ν (2^j)) / log 2

theorem zoom_saving (ν : ProbabilityMeasure RealField) (ht : 0 < t) (hs : 0 < s) :
    midpointSaving (limitBias (zoomLaw ν ht)) s =
      midpointSaving (limitBias ν) (t*s) / fieldFluctuation ν ht := by
  rw [midpointSaving,midpointSaving,← mul_add]
  simp only [limitBias,dite_eq_left hs,dite_eq_left (add_pos hs hs),zoom_bias,
    dite_eq_left (mul_pos ht hs),dite_eq_left (mul_pos ht (add_pos hs hs)),add_div,sub_div]

theorem zoom_saving_ratio (ν : ProbabilityMeasure RealField) (ht : 0 < t) (hs : 0 < s)
    (hp : 0 < fieldFluctuation ν ht) (hq : 0 < midpointSaving (limitBias ν) 1) :
    savingRatio (zoomLaw ν ht) s = savingRatio ν (t*s) / savingRatio ν t := by
  unfold savingRatio
  rw [zoom_saving ν ht hs,zoom_saving ν ht zero_lt_one,mul_one,
    div_div_div_cancel_right₀ hp.ne',div_div_div_cancel_right₀ hq.ne']

theorem SpaceTimeLimits.saving_orbit (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ∀ Q, IsScalingLimit V Q → IsScalingLimit V (zoomTwo Q)) :
    AdditiveOrbit (IsScalingLimit V) zoomTwo savingChange := by
  intro Q hQ
  have hr := h.saving_ratios hp hK hc₀ hc₁ hβ
  have hq : 0 < midpointSaving (limitBias Q) 1 := by
    obtain ⟨L,hL,hν⟩ := hQ
    exact (h.saving_limit hK hc₀ hc₁ hβ hL hν zero_lt_one).1
  refine ⟨hz Q hQ,?_,?_⟩
  · rw [savingChange,pow_zero,savingRatio,div_self hq.ne',log_one,zero_div]
  intro j
  have ht : (0:ℝ) < 2 := by norm_num
  have hs : (0:ℝ) < 2^j := by positivity
  rw [savingChange,savingChange,savingChange,pow_one,pow_succ',zoomTwo,
    zoom_saving_ratio Q ht hs ((h.profile hQ).2 _ ht).1 hq,
    log_div (hr.positive hQ (mul_pos ht hs)).ne' (hr.positive hQ ht).ne']
  ring

end FPP3
