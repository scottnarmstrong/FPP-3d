module

public import FPP3.Directed.GainSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exact tests for either index in terms of finite strings of midpoint gains
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

/-- Strict bounds can be tested using finite windows chosen separately
for each law. The lower and upper tests need not use the same window. -/
theorem SpaceTimeLimits.gain_tests (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hK : 0 < K)
    (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    DyadicTests V gainAverage (lowerIndex A) (upperIndex A) := by
  obtain ⟨hl,hu⟩ := h.bias_dyadic hp hT hc hc₀ hc₁
  constructor
  · intro a
    rw [hl]
    refine forall_congr' fun ν => forall_congr' fun hν => exists_congr fun n => ?_
    rw [(h.directed hK hν).gain_average (h.profile hν) hc₁]
  intro b
  rw [hu]
  refine forall_congr' fun ν => forall_congr' fun hν => exists_congr fun n => ?_
  rw [(h.directed hK hν).gain_average (h.profile hν) hc₁]

theorem SpaceTimeLimits.gain_extremes (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hK : 0 < K)
    (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    ∀ κ ∈ ({lowerIndex A,upperIndex A} : Set ℝ),
      ∃ ν : ProbabilityMeasure RealField, IsScalingLimit V ν ∧
        FieldExponent ν κ ∧ Tendsto (gainAverage ν) atTop (𝓝 κ) := by
  intro κ hk
  obtain ⟨ν,hν,_,he⟩ := (h.extremes hp hT hc hc₀ hc₁).2 κ hk
  exact ⟨ν,hν,he,(h.directed hK hν).gain_limit (h.profile hν) hc₁ he⟩

/-- It suffices to find one finite average per law for each accuracy.
No bound on the number of doublings is required. -/
theorem SpaceTimeLimits.gain_criterion {κ : ℝ} (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hK : 0 < K)
    (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) :
    (∀ ν, IsScalingLimit V ν → ∀ ε : ℝ, 0 < ε →
      ∃ n : ℕ, 0 < n ∧ |gainAverage ν n - κ| < ε) ↔
      (lowerIndex A = κ ∧ upperIndex A = κ) ∧
      Tendsto (fun n => log (A n) / log n) atTop (𝓝 κ) ∧
      ∀ ν, IsScalingLimit V ν → FieldExponent ν κ := by
  constructor
  · intro he
    have hh := h.gain_tests hp hT hK hc hc₀ hc₁
    have hx (ε : ℝ) (hε : 0 < ε) : κ-ε ≤ lowerIndex A ∧ upperIndex A ≤ κ+ε := by
      apply hh.enclose
      intro ν hν
      obtain ⟨n,hn,hh⟩ := he ν hν ε hε
      rw [abs_lt] at hh
      exact ⟨n,hn,by linarith only [hh],by linarith only [hh]⟩
    apply (h.squeeze hp hT hc hc₀ hc₁).mp
    intro k hk
    obtain ⟨hl,hu⟩ := h.sandwich hp hT hc hk
    refine Set.mem_singleton_iff.mpr (le_antisymm ?_ ?_)
    · exact le_of_forall_pos_le_add fun ε hε => hu.trans (hx ε hε).2
    exact le_of_forall_pos_le_add fun ε hε => sub_le_iff_le_add.mp ((hx ε hε).1.trans hl)
  rintro ⟨_,_,hall⟩ ν hν ε hε
  have ht := (h.directed hK hν).gain_limit (h.profile hν) hc₁ (hall ν hν)
  simpa only [Real.dist_eq] using
    ((eventually_gt_atTop 0).and (Metric.tendsto_nhds.mp ht ε hε)).exists

end FPP3
