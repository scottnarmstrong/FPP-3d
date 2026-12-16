module

public import FPP3.Directed.MeanSaving
public import FPP3.Orbit.ZoomGroup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The midpoint saving as a scale that needs no time constant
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
    {ρ w u v h : ℝ} {X : RealField}

/-- Expected extra cost of prescribing the midpoint. The same expression
can be evaluated on raw means or on means centered by any linear function. -/
noncomputable def midpointSaving (m : ℝ → ℝ) (t : ℝ) : ℝ :=
  m t + m t - m (t+t)

noncomputable def savingRatio (ν : ProbabilityMeasure RealField) (t : ℝ) : ℝ :=
  midpointSaving (limitBias ν) t / midpointSaving (limitBias ν) 1

theorem saving_affine (m : ℝ → ℝ) (v u t : ℝ) :
    midpointSaving (fun s => m s/u - v*s) t = midpointSaving m t / u := by
  unfold midpointSaving
  ring

theorem SpaceTimeLimits.saving_window (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop, midpointSaving m n / A n ∈ Ioo r r⁻¹ := by
  simpa only [midpointSaving,add_mul,one_mul] using
    h.mean_saving hK hc₀ hc₁ hβ zero_lt_one zero_lt_one

theorem SpaceTimeLimits.saving_limit (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hL : Tendsto L atTop atTop) (hν : Tendsto (fun j => V (L j)) atTop (𝓝 ν))
    (ht : 0 < t) :
    0 < midpointSaving (limitBias ν) t ∧
      Tendsto (fun j => midpointSaving m (t*L j) / A (L j)) atTop
        (𝓝 (midpointSaving (limitBias ν) t)) := by
  obtain ⟨hb,hm,_⟩ := h.2.2 L ν hL hν
  have hd := h.directed hK (show IsScalingLimit V ν from ⟨L,hL,hν⟩)
  have he := (hm t ht).2
  simp only [midpointSaving,limitBias,dite_eq_left ht,dite_eq_left (add_pos ht ht)]
  refine ⟨sub_pos.mpr (hd.strict_bias hb hc₀ hc₁ hβ ht ht),?_⟩
  simpa only [add_mul,add_div,sub_div] using ((he.add he).sub (hm _ (add_pos ht ht)).2)

theorem SpaceTimeLimits.saving_ratios (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) :
    LimitRatios V (midpointSaving m) savingRatio := by
  obtain ⟨r,hr,hw⟩ := h.saving_window hK hc₀ hc₁ hβ
  constructor
  · filter_upwards [hw,eventually_ge_atTop T] with n hn ht
    simpa only [zero_mul] using (lt_div_iff₀ (hp.positive ht)).mp (hr.trans hn.1)
  intro L Q hL hQ t ht
  obtain ⟨hu,hu'⟩ := h.saving_limit hK hc₀ hc₁ hβ hL hQ zero_lt_one
  obtain ⟨hv,hv'⟩ := h.saving_limit hK hc₀ hc₁ hβ hL hQ ht
  refine ⟨div_pos hv hu,(hv'.div hu' hu.ne').congr' ?_⟩
  filter_upwards [hL.eventually (eventually_ge_atTop T)] with j hj
  rw [Pi.div_apply,one_mul,div_div_div_cancel_right₀ (hp.positive hj).ne']

end FPP3
