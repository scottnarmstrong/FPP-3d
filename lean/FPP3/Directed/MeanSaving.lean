module

public import FPP3.Directed.StrictBias
public import FPP3.Directed.OriginControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The strict mean saving has fluctuation order at every large distance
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

/-- The two durations are fixed but do not need to be equal. -/
theorem SpaceTimeLimits.mean_saving (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : 0 < s) (ht : 0 < t) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop,
      (m (s*n) + m (t*n) - m ((s+t)*n)) / A n ∈ Ioo r r⁻¹ := by
  by_contra hbad
  simp only [eventually_atTop] at hbad
  push Not at hbad
  choose L hL hx using fun j : ℕ => hbad (timeMesh j) (timeMesh_pos j) (j:ℝ)
  have hl := tendsto_atTop_mono hL tendsto_natCast_atTop_atTop
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 L hl
  have he : IsScalingLimit V Q := ⟨L ∘ τ,hl.comp hτ.tendsto_atTop,hQ⟩
  obtain ⟨hp,hm,_⟩ := h.2.2 (L ∘ τ) Q (hl.comp hτ.tendsto_atTop) hQ
  have ha := sub_pos.mpr ((h.directed hK he).strict_bias hp hc₀ hc₁ hβ hs ht)
  have hw := ((hm s hs).2.add (hm t ht).2).sub (hm _ (add_pos hs ht)).2
  have hsmall := timeMesh_tendsto.comp hτ.tendsto_atTop
  have hbig := (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ)<2)).comp hτ.tendsto_atTop
  have hlarge := hw.eventually (gt_mem_nhds (lt_add_one _))
  obtain ⟨j,h₁,h₂,h₃⟩ := ((hsmall.eventually_lt hw ha).and (hlarge.and
    (hbig.eventually (eventually_ge_atTop (fieldBias Q hs + fieldBias Q ht -
      fieldBias Q (add_pos hs ht) + 1))))).exists
  apply hx (τ j)
  simp only [mem_Ioo,sub_div,add_div,timeMesh,inv_inv]
  exact ⟨h₁,lt_of_lt_of_le h₂ h₃⟩

end FPP3
