module

public import FPP3.Directed.OnePoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exponential control above the exact radius of a limit law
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

open scoped ENNReal

theorem SpaceTimeLimits.profile (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hν : IsScalingLimit V ν) : ProfileBounds ν c c₀ c₁ α β := by
  obtain ⟨L,hL,hν⟩ := hν
  exact (h.2.2 _ _ hL hν).1

theorem ProfileBounds.radius_pos (h : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t) :
    0 < fieldRadius ν ht :=
  pos_of_mul_pos_right ((h.2 t ht).1.trans_le (h.2 t ht).2.2.1) (sqrt_nonneg _)

theorem ProfileBounds.expControl (h : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t)
    (hR : fieldRadius ν ht < R) : ExpControl (ν : Measure RealField) (realOrigin ht) R := by
  let S := {r : ℝ | 0 < r ∧ ExpControl (ν : Measure RealField) (realOrigin ht) r}
  have hne : S.Nonempty := by
    by_contra hn
    have hh := h.radius_pos ht
    change 0 < sInf S at hh
    rw [Set.not_nonempty_iff_eq_empty.mp hn,Real.sInf_empty] at hh
    exact lt_irrefl _ hh
  obtain ⟨r,⟨hr,he⟩,hr'⟩ := exists_lt_of_csInf_lt hne hR
  refine (lintegral_mono ?_).trans he
  intro X
  exact ENNReal.ofReal_le_ofReal (exp_le_exp.mpr
    (div_le_div_of_nonneg_left (abs_nonneg _) hr hr'.le))

theorem ProfileBounds.origin_integrable (h : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t) :
    Integrable (realOrigin ht) (ν : Measure RealField) := by
  have hr := h.radius_pos ht
  have hm := (realOrigin_continuous ht).measurable
  have hi := (expControl_integrable hm (h.expControl ht (lt_add_one _))).1
  refine integrable_quadratic hm (hi.const_mul
    ((Nat.factorial 2 : ℝ) * (fieldRadius ν ht + 1)^2)) fun X => ?_
  rw [← sq_abs]
  exact abs_pow_le_exp_scaled (by positivity) 2 _

end FPP3
