module

public import FPP3.Indices.LimitRange
public import FPP3.Indices.AxisExponent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A criterion for the existence and value of the fluctuation exponent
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

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField} {ρ κ : ℝ}

theorem SpaceTimeLimits.all_exponents (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁)
    (hl : lowerIndex A = κ) (hu : upperIndex A = κ)
    (hν : IsScalingLimit V ν) : FieldExponent ν κ := by
  obtain ⟨L,hL,hν⟩ := hν
  obtain ⟨hprofile,hlim,_⟩ := h.2.2 L ν hL hν
  have hh := hp.every_center hT hc hl hu (tendsto_log_atTop.comp hL)
  refine hprofile.exponent hc₀ hc₁ (hh.limit (fun _ ht => hp.positive ht)
    strictMono_id (fun _ ht => hprofile.positive ht) ?_)
  intro t ht
  rw [limitAmplitude,dite_eq_left ht]
  refine (hlim t ht).1.congr' ?_
  filter_upwards [hL.eventually (eventually_gt_atTop 0)] with j hj
  simp only [Function.comp_apply,id_eq,exp_log hj]

/-- It suffices to determine the exponent on the laws where a power at
infinity exists. This also fixes the behavior at the short-time end of
every limit law, even if the full family of laws fails to converge. -/
theorem SpaceTimeLimits.squeeze (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    (scalingExponents V ⊆ {κ}) ↔
      (lowerIndex A = κ ∧ upperIndex A = κ) ∧
      Tendsto (fun n => log (A n) / log n) atTop (𝓝 κ) ∧
      ∀ ν, IsScalingLimit V ν → FieldExponent ν κ := by
  constructor
  · intro hs
    obtain ⟨hle,hge⟩ := h.range hp hT hc hc₀ hc₁
    have hl := Set.mem_singleton_iff.mp (hs hle.1)
    have hu := Set.mem_singleton_iff.mp (hs hge.1)
    exact ⟨⟨hl,hu⟩,hp.exponent hT hc hl hu,
      fun _ hh => h.all_exponents hp hT hc hc₀ hc₁ hl hu hh⟩
  rintro ⟨_,_,hall⟩ k ⟨Q,hQ,hk⟩
  exact Set.mem_singleton_iff.mpr (tendsto_nhds_unique hk (hall _ hQ).1.1)

end FPP3
