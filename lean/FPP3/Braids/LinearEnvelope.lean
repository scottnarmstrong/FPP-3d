module

public import FPP3.Braids.InterpolationTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A linear growth bound on the rational correction
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}

def LinearEnvelope (X : RationalField) (a b : ℚ) (K : ℝ) : Prop :=
  ∀ s t : ℚ, a ≤ s → s < t → t ≤ b → ∀ x y, |rationalError X s t x y| ≤
    K * (1 + ‖x‖ + ‖y‖)

noncomputable def interpolationFactor (α C : ℝ) : ℝ :=
  (1 + 16000*(1 + 2 * dyadicSeries α * C)) * (2 * dyadicSeries α) * C

theorem interpolationFactor_nonneg (hα : 0 < α) (hC : 0 ≤ C) :
    0 ≤ interpolationFactor α C := by
  have he := zero_le_one.trans (dyadicSeries_one hα)
  unfold interpolationFactor
  positivity

theorem enlargedBudget_eq (α C v : ℝ) (m n : ℕ) :
    enlargedBudget α C v m n = interpolationFactor α C * (dyadicRatio α)^n *
      (v+16+16*((m:ℝ)+(n:ℝ))) := by
  unfold enlargedBudget dyadicBudget dyadicWeight interpolationFactor
  rw [dyadicSize_factor]
  ring

theorem radius_rank (x y : BraidSpace) :
    ∃ m : ℕ, ‖x‖ ≤ (2:ℝ)^m ∧ ‖y‖ ≤ (2:ℝ)^m ∧ (m:ℝ) ≤ 1 + ‖x‖ + ‖y‖ := by
  let m := ⌈‖x‖ + ‖y‖⌉₊
  have ht : (m:ℝ) ≤ (2:ℝ)^m := by
    have hh := one_add_mul_le_pow (by norm_num : (-2:ℝ) ≤ 1) m
    rw [one_add_one_eq_two,mul_one] at hh
    exact (le_add_of_nonneg_left zero_le_one).trans hh
  have he := (Nat.le_ceil (‖x‖ + ‖y‖)).trans ht
  exact ⟨m,(le_add_of_nonneg_right (norm_nonneg _)).trans he,
    (le_add_of_nonneg_left (norm_nonneg _)).trans he,
    (Nat.ceil_lt_add_one (by positivity : 0 ≤ ‖x‖+‖y‖)).le.trans_eq (by ring)⟩

theorem rational_linear_envelope (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (h : RationalInterpolation X o α C v) :
    LinearEnvelope X o (o+1) (interpolationFactor α C * (v+32)) := by
  intro s t hs hst ht x y
  obtain ⟨m,hx,hy,hm⟩ := radius_rank x y
  have he : (t:ℝ) - (s:ℝ) ≤ dyadicSize 0 := by
    rw [dyadicSize,pow_zero,inv_one]
    exact_mod_cast sub_le_iff_le_add'.mpr (ht.trans (add_le_add hs le_rfl))
  refine (h m 0 s t hs hst ht he x y hx hy).trans ?_
  rw [enlargedBudget_eq,pow_zero,mul_one,Nat.cast_zero,add_zero,mul_assoc (interpolationFactor α C)]
  apply mul_le_mul_of_nonneg_left _ (interpolationFactor_nonneg hα hC)
  have he' := mul_nonneg hv (add_nonneg (norm_nonneg x) (norm_nonneg y))
  linarith only [hm,he',norm_nonneg x,norm_nonneg y]

end FPP3
