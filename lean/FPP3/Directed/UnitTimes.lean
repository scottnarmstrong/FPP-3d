module

public import FPP3.Directed.ExtendPath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Extending the path estimate to the closed real interval
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem unit_times (ht : t ∈ Icc (0:ℝ) 1) :
    ∃ r : ℕ → ℚ, (∀ j, r j ∈ Icc (0:ℚ) 1) ∧ Tendsto (fun j => (r j : ℝ)) atTop (𝓝 t) := by
  obtain ⟨r,hr⟩ := rational_times t
  refine ⟨unitClip ∘ r,fun _ => unitClip_mem _,?_⟩
  have hh := (tendsto_const_nhds (x := (0:ℝ))).max (hr.min (tendsto_const_nhds (x := (1:ℝ))))
  simpa only [unitClip,Function.comp_apply,Rat.cast_max,Rat.cast_min,Rat.cast_zero,Rat.cast_one,
    min_eq_left ht.2,max_eq_right ht.1] using hh

theorem path_limit_bound (γ : C(ℝ,BraidSpace))
    (h : ∀ l ∈ Icc (0:ℚ) 1, ∀ m ∈ Icc (0:ℚ) 1, l ≤ m →
      dist (γ l) (γ m) ≤ K * √((m:ℝ)-l))
    (hs : s ∈ Icc (0:ℝ) 1) (ht : t ∈ Icc (0:ℝ) 1) (hst : s < t) :
    dist (γ s) (γ t) ≤ K * √(t-s) := by
  obtain ⟨l,hl,hl'⟩ := unit_times hs
  obtain ⟨m,hm,hm'⟩ := unit_times ht
  have hx := (γ.continuous.tendsto s).comp hl'
  have hy := (γ.continuous.tendsto t).comp hm'
  refine le_of_tendsto_of_tendsto (hx.dist hy) ((hm'.sub hl').sqrt.const_mul K) ?_
  filter_upwards [hl'.eventually_lt hm' hst] with j hj
  exact h _ (hl j) _ (hm j) (by exact_mod_cast hj.le)

end FPP3
