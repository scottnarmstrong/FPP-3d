module

public import FPP3.Growth.Mixing
public import FPP3.Growth.CriticalCells
public import FPP3.Braids.ScaledInterpolation
public import FPP3.Braids.ScaledTight
public import FPP3.Slow.SlowCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A common finite obstruction to the critical upper power

A counterexample on every growing past window, with the exponent
approaching 1/3, would give a single limiting field with the critical
moment bound at every rational duration in (0,1].
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {i : RationalStep} {ν μ : ProbabilityMeasure RationalField}
    {μₙ : ℕ → ProbabilityMeasure RationalField} {ρ s t : ℝ}

theorem closed_origin_scale {ν : ProbabilityMeasure RationalField} (hm : OriginMoments ν)
    (i : RationalStep) (hs : 0 < s)
    (h : ∀ t : ℝ, s < t → IsOs (ν : Measure RationalField) 1 t (fun X => |rationalOrigin i X|)) :
    IsOs (ν : Measure RationalField) 1 s (fun X => |rationalOrigin i X|) := by
  rw [slow_origin_os hm i hs]
  have hi := inv_pos.mpr hs
  have hc : ContinuousAt (originRay ν i) s⁻¹ :=
    (originRay_continuous hm i (show 0 < s⁻¹ + 1 by positivity)).continuousAt
      (Icc_mem_nhds hi (lt_add_one _))
  have ht : Tendsto (fun t : ℝ => originRay ν i t⁻¹) (𝓝[>] s) (𝓝 (originRay ν i s⁻¹)) :=
    (hc.tendsto.comp (continuousAt_id.inv₀ hs.ne')).mono_left inf_le_left
  apply le_of_tendsto ht
  filter_upwards [self_mem_nhdsWithin] with t hst
  exact (slow_origin_os hm i (hs.trans hst)).mp (h t hst)

theorem ScaleLimit.power (h : ScaleLimit ρ μₙ μ) (hν : ∀ n, SlowBase (μₙ n) ρ)
    (i : RationalStep) {α : ℕ → ℝ} {β : ℝ} (hα : Tendsto α atTop (𝓝 β))
    (ht : ∀ᶠ n in atTop, IsOs (μₙ n : Measure RationalField) 1
      ((stepSize i)^(α n)) (fun X => |rationalOrigin i X|)) :
    IsOs (μ : Measure RationalField) 1 ((stepSize i)^β) (fun X => |rationalOrigin i X|) := by
  have hs := stepSize_pos i
  apply closed_origin_scale h.origin_moments i (Real.rpow_pos_of_pos hs _)
  intro v hv
  have hv' := (Real.rpow_pos_of_pos hs _).trans hv
  rw [slow_origin_os h.origin_moments i hv']
  apply le_of_tendsto (h.originRay_tendsto i (inv_pos.mpr hv'))
  have hlim := (Real.continuousAt_const_rpow hs.ne').tendsto.comp hα
  filter_upwards [ht,hlim.eventually (gt_mem_nhds hv)] with n hn hn'
  exact (slow_origin_os (hν n).moments i hv').mp
    (hn.mono_scale zero_le_one (Real.rpow_pos_of_pos hs _) (le_of_lt hn'))

theorem ScaleLimit.slow_base (h : ScaleLimit ρ μₙ μ)
    (hν : ∀ n, SlowBase (μₙ n) ρ) : SlowBase μ ρ := by
  have hi := h.spatial hν
  exact ⟨⟨h.regular,h.stationary,h.shear,h.independent,h.pressure,h.origin_moments,h.origin_mean,
      fun i hi' => h.power hν i tendsto_const_nhds
        (Eventually.of_forall fun j => (hν j).past i hi')⟩,
    h.normalized hν,hi,h.pairs hν,h.associated hν,spatial_mixing h.regular h.stationary hi⟩

theorem finite_past_obstruction (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ β D : ℝ, 3/10 ≤ β ∧ β < 1/3 ∧ 1 < D ∧
      ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
        (∀ i, 1 ≤ D * stepSize i → stepSize i ≤ 1 →
          IsOs (ν : Measure RationalField) 1 ((stepSize i)^β)
            (fun X => |rationalOrigin i X|)) → False := by
  by_contra hn
  have ha (j : ℕ) : ∃ ν : ProbabilityMeasure RationalField, SlowBase ν ρ ∧
      ∀ i, 1 ≤ ((j:ℝ)+2) * stepSize i → stepSize i ≤ 1 →
        IsOs (ν : Measure RationalField) 1 ((stepSize i)^(criticalIndex j))
          (fun X => |rationalOrigin i X|) := by
    by_contra hh
    exact hn ⟨criticalIndex j,(j:ℝ)+2,(criticalIndex_bounds j).1,(criticalIndex_bounds j).2,
      by linarith [Nat.cast_nonneg (α := ℝ) j],fun ν hv hg => hh ⟨ν,hv,hg⟩⟩
  choose v hv he using ha
  obtain ⟨φ,ν,hφ,ht⟩ := scaled_subsequence hρ hr (fun j => (hv j).scaled)
  have hl : ScaleLimit ρ (v ∘ φ) ν := ⟨hρ,hr,fun j => (hv _).scaled,ht⟩
  have hb (j) : SlowBase ((v ∘ φ) j) ρ := hv _
  have hx := hl.slow_base hb
  apply hx.exclude_critical hx.scaled.time_continuous
  intro i hi
  refine hl.power hb i (tendsto_criticalIndex.comp hφ.tendsto_atTop) ?_
  have hs := stepSize_pos i
  filter_upwards [(tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop).eventually
    (eventually_ge_atTop (1/stepSize i))] with j hj
  exact he _ _ ((div_le_iff₀ hs).mp (hj.trans (le_add_of_nonneg_right (by norm_num)))) hi

end FPP3
