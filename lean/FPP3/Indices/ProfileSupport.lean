module

public import FPP3.Indices.SelectedLaws
public import FPP3.Indices.ForwardCenters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Profiles above or below a power for every forward time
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

/-- The observations are ratios of an original positive profile at two
scales. Each ratio has a positive limit wherever the field laws converge. -/
def LimitRatios (V : ℝ → ProbabilityMeasure RealField) (A : ℝ → ℝ)
    (B : ProbabilityMeasure RealField → ℝ → ℝ) : Prop :=
  (∀ᶠ n in atTop, 0 < A n) ∧
  ∀ (L : ℕ → ℝ) (ν : ProbabilityMeasure RealField), Tendsto L atTop atTop →
    Tendsto (fun j => V (L j)) atTop (𝓝 ν) →
    ∀ t : ℝ, 0 < t → 0 < B ν t ∧
      Tendsto (fun j => A (t * L j) / A (L j)) atTop (𝓝 (B ν t))

theorem SpaceTimeLimits.ratios (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) : LimitRatios V A limitAmplitude := by
  refine ⟨(eventually_ge_atTop T).mono fun _ ht => hp.positive ht,?_⟩
  intro L ν hL hν t ht
  obtain ⟨hb,hlim,_⟩ := h.2.2 L ν hL hν
  exact ⟨hb.positive ht,by rw [limitAmplitude,dite_eq_left ht]; exact (hlim t ht).1⟩

/-- Apply the forward selection with d = 1 for the upper index and
d = -1 for the lower index. The same law works at every time t ≥ 1. -/
theorem LimitRatios.support {F : ℝ → ℝ} (h : LimitRatios V F B)
    (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hs : SharpSlope (fun x => d * logProfile F x) (d*κ)) :
    ∃ ν : ProbabilityMeasure RealField, IsScalingLimit V ν ∧
      ∀ t : ℝ, 1 ≤ t → d*(κ*log t) ≤ d*log (B ν t) := by
  obtain ⟨p,hp,hh⟩ := hs.forward_centers
  let L (n) := exp (p n)
  have hL : Tendsto L atTop atTop := tendsto_exp_atTop.comp hp
  obtain ⟨τ,Q,hτ,hQ⟩ := hl.2.1 L hL
  have ht := hL.comp hτ.tendsto_atTop
  refine ⟨Q,⟨L ∘ τ,ht,hQ⟩,?_⟩
  intro t ht₁
  have hpos := zero_lt_one.trans_le ht₁
  obtain ⟨hq,hb⟩ := h.2 _ _ ht hQ t hpos
  have hx := ((timeMesh_tendsto.comp hτ.tendsto_atTop).mul_const (log t + 1))
  have hy := (tendsto_const_nhds (x := d*κ*log t)).sub hx
  rw [zero_mul,sub_zero,mul_assoc d κ] at hy
  refine le_of_tendsto_of_tendsto hy ((hb.log hq.ne').const_mul d) ?_
  have hL' := ht.const_mul_atTop hpos
  filter_upwards [hτ.tendsto_atTop.eventually (hh (log t) (log_nonneg ht₁)),
    ht.eventually h.1,hL'.eventually h.1] with j hj h₁ h₂
  rw [log_div h₂.ne' h₁.ne',mul_sub]
  simpa only [Function.comp_apply,logProfile,exp_add,exp_log hpos,mul_comm (exp (p (τ j))) t,
    L,mul_assoc d κ] using hj

end FPP3
