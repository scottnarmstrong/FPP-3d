module

public import FPP3.Directed.LimitDetour
public import FPP3.Directed.OriginControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Transferring a positive-probability gap back to all large distances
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

theorem SpaceTimeLimits.open_lower (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (U : ℝ → Set RealField) (ho : ∀ r, IsOpen (U r)) (hm : Antitone U)
    (hw : ∀ ν, IsScalingLimit V ν → ∃ r : ℝ, 0 < r ∧ 0 < (ν : Measure RealField) (U r)) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop,
      ENNReal.ofReal r ≤ (V n : Measure RealField) (U r) := by
  by_contra hbad
  simp only [eventually_atTop] at hbad
  push Not at hbad
  choose L hL hx using fun j : ℕ => hbad (timeMesh j) (timeMesh_pos j) (j:ℝ)
  have hl := tendsto_atTop_mono hL tendsto_natCast_atTop_atTop
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 L hl
  obtain ⟨r,hr,hp⟩ := hw Q ⟨L ∘ τ,hl.comp hτ.tendsto_atTop,hQ⟩
  have ht := timeMesh_tendsto.comp hτ.tendsto_atTop
  have he (k : ℕ) : (Q : Measure RealField) (U r) ≤ ENNReal.ofReal (timeMesh k) := by
    refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto hQ (ho r)).trans
      (liminf_le_of_frequently_le (Eventually.frequently ?_))
    filter_upwards [ht.eventually (ge_mem_nhds hr),
      ht.eventually (ge_mem_nhds (timeMesh_pos k))] with j hj hj'
    exact (measure_mono (hm hj)).trans
      ((hx (τ j)).le.trans (ENNReal.ofReal_le_ofReal hj'))
  have hh := ge_of_tendsto (ENNReal.continuous_ofReal.continuousAt.tendsto.comp timeMesh_tendsto)
    (Eventually.of_forall he)
  rw [ENNReal.ofReal_zero] at hh
  exact hp.not_ge hh

theorem SpaceTimeLimits.detour (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : 0 < s) (ht : 0 < t) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop,
      ENNReal.ofReal r ≤ (V n : Measure RealField) (Detour hs ht r) := by
  apply h.open_lower _ (detour_open hs ht) (fun _ _ => detour_mono hs ht)
  exact fun ν hν => (h.directed hK hν).detour (h.profile hν) hc₀ hc₁ hβ hs ht

end FPP3
