module

public import FPP3.Braids.ResidualScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A rare-event estimate without measurability of the exceptional set
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem difference_integral {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F G A : Ω → ℝ} (hi : Integrable F P) (hj : Integrable G P)
    (ha : Integrable (fun x => (A x)^2) P) (ht : 0 ≤ T)
    (h : ∀ᵐ x ∂P, |F x| + |G x| ≤ A x) :
    T * |(∫ x, F x ∂P) - ∫ x, G x ∂P| ≤
      P.real {x | F x ≠ G x} * T^2 + ∫ x, (A x)^2 ∂P := by
  let S := toMeasurable P {x | F x ≠ G x}
  have hs : MeasurableSet S := measurableSet_toMeasurable _ _
  have hu : Integrable (S.indicator (fun _ => T^2)) P := (integrable_const _).indicator hs
  have hn : ∀ᵐ x ∂P, T*|F x-G x| ≤ S.indicator (fun _ => T^2) x + (A x)^2 := by
    filter_upwards [h] with x hx
    by_cases h₀ : x ∈ S
    · rw [indicator_of_mem h₀]
      have hh := mul_le_mul_of_nonneg_left ((abs_sub _ _).trans hx) ht
      linarith only [hh,sq_nonneg (T-A x),sq_nonneg T,sq_nonneg (A x)]
    have he : F x = G x := by
      by_contra hf
      exact h₀ (subset_toMeasurable P {x | F x ≠ G x} hf)
    rw [indicator_of_notMem h₀,he,sub_self,abs_zero,mul_zero,zero_add]
    exact sq_nonneg _
  rw [← integral_sub hi hj]
  refine (mul_le_mul_of_nonneg_left abs_integral_le_integral_abs ht).trans ?_
  rw [← integral_const_mul]
  have hr := integral_mono_ae ((hi.sub hj).abs.const_mul T) (hu.add ha) hn
  simp only [Pi.add_apply,Pi.sub_apply] at hr
  rw [integral_add hu ha,integral_indicator_const _ hs,smul_eq_mul] at hr
  simpa only [S,Measure.real,measure_toMeasurable] using hr

end FPP3
