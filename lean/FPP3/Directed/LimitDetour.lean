module

public import FPP3.Directed.Detour
public import FPP3.Directed.StrictBias
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Positive probability of a detour in each limiting field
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

theorem DirectedLaw.detour (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : 0 < s) (ht : 0 < t) :
    ∃ r : ℝ, 0 < r ∧ 0 < (ν : Measure RealField) (Detour hs ht r) := by
  by_contra! hbad
  have he (k : ℕ) : ∀ᵐ X ∂(ν : Measure RealField), X ∉ Detour hs ht (timeMesh k) := by
    refine ae_iff.mpr ?_
    simpa only [not_not,Set.ofPred_mem_eq] using
      (nonpos_iff_eq_zero.mp (hbad _ (timeMesh_pos k)))
  apply (h.strict_bias hp hc₀ hc₁ hβ hs ht).ne
  apply h.bias_sum hp hs ht
  filter_upwards [h.regular,ae_all_iff.mpr he] with X hX hn
  have h₁ : splitLoss hs ht X 0 ≤ 0 := by
    by_contra! hh
    obtain ⟨k,hk⟩ := detour_of_pos hs ht hh
    exact hn k hk
  have h₂ : 0 ≤ splitLoss hs ht X 0 := by
    have hi := (hX.1 0 s (s+t) hs (lt_add_of_pos_right _ ht) 0 0).1 0
    rw [realCost_apply X (add_pos hs ht),realCost_apply X hs,
      realCost_apply X (lt_add_of_pos_right s ht)] at hi
    exact sub_nonneg.mpr hi
  rw [splitLoss_zero] at h₁ h₂
  exact (sub_eq_zero.mp (le_antisymm h₁ h₂)).symm

theorem DirectedLaw.positive_gain (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) (ht : 0 < t) :
    0 < 2 * fieldBias ν ht - fieldBias ν (add_pos ht ht) := by
  rw [two_mul,sub_pos]
  exact h.strict_bias hp hc₀ hc₁ hβ ht ht

end FPP3
