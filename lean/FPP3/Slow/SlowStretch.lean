module

public import FPP3.Slow.SlowCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic normalization for short and long windows
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

noncomputable def slowBudget (ρ t : ℝ) : ℝ :=
  if t < 1 then t^ρ else 2*t^((1:ℝ)/22)

theorem slowBudget_pos (ρ : ℝ) (ht : 0 < t) : 0 < slowBudget ρ t := by
  unfold slowBudget
  split <;> positivity

theorem slowBudget_short (ρ : ℝ) (ht : t < 1) : slowBudget ρ t = t^ρ :=
  ite_eq_left ht

theorem slowBudget_long (ρ : ℝ) (ht : 1 ≤ t) :
    slowBudget ρ t = 2*t^((1:ℝ)/22) :=
  ite_eq_right ht.not_gt

theorem SlowLaw.long_cover (hν : SlowLaw ν ρ) (hr : ρ ≤ 1/100) (ht : 1 ≤ t) :
    SlowCover ν ρ t (2*t^((1:ℝ)/22-ρ)) := by
  have ha : 0 ≤ (1:ℝ)/22-ρ := by linarith
  intro i hi
  have hs := stepSize_pos i
  rcases le_total (stepSize i) 1 with h | h
  · have h₁ := Real.one_le_rpow ht ha
    exact (hν.past i h).mono_scale zero_le_one (by positivity)
      (le_mul_of_one_le_left (by positivity) (by linarith))
  refine (hν.future i h).mono_scale zero_le_one (by positivity) ?_
  rw [mul_assoc,show (stepSize i)^((1:ℝ)/22) =
      (stepSize i)^((1:ℝ)/22-ρ) * (stepSize i)^ρ by
    rw [← Real.rpow_add hs,sub_add_cancel]]
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (Real.rpow_le_rpow hs.le hi ha) (by positivity)) (by norm_num)

theorem SlowLaw.cover (hν : SlowLaw ν ρ) (hr : ρ ≤ 1/100) (ht : 0 < t) :
    SlowCover ν ρ t (slowBudget ρ t / t^ρ) := by
  rcases lt_or_ge t 1 with h | h
  · rw [slowBudget_short ρ h,div_self (Real.rpow_pos_of_pos ht _).ne']
    exact hν.scaled.slow_cover h.le le_rfl
  rw [slowBudget_long ρ h,mul_div_assoc,← Real.rpow_sub ht]
  exact hν.long_cover hr h

theorem SlowLaw.stretch (hν : SlowLaw ν ρ) (hr : ρ ≤ 1/100) (hu : 0 < u) (hW : 0 < W)
    (hU : W^2 = (u:ℝ)*slowBudget ρ (u:ℝ)) :
    ScaledModel (stretchLaw ν hu W (slowBudget ρ (u:ℝ))) ρ := by
  have ht : 0 < (u:ℝ) := by exact_mod_cast hu
  have hQ := slowBudget_pos ρ ht
  have he := div_mul_cancel₀ (slowBudget ρ (u:ℝ)) (Real.rpow_pos_of_pos ht ρ).ne'
  have hh := (hν.cover hr ht).stretch hν.scaled (by positivity) hu le_rfl hW (by rwa [he])
  rwa [he] at hh

end FPP3
