module

public import FPP3.Braids.FreeUniqueness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An envelope with spatial slope smaller than that of the initial price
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
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


def UnitEnvelope (X : RationalField) (K : ℝ) : Prop :=
  ∀ a b : ℚ, 0 ≤ a → a < b → b ≤ 1 → ∀ x y,
    |rationalError X a b x y| ≤ K+(‖x‖+‖y‖)/16

theorem radius_rank_scaled (x y : BraidSpace) (n : ℕ) :
    ∃ m : ℕ, ‖x‖ ≤ (2:ℝ)^m ∧ ‖y‖ ≤ (2:ℝ)^m ∧
      (m:ℝ) ≤ n+1+(‖x‖+‖y‖)/(2:ℝ)^n := by
  obtain ⟨k,hx,hy,hk⟩ := radius_rank (((2:ℝ)^n)⁻¹ • x) (((2:ℝ)^n)⁻¹ • y)
  simp only [norm_smul,Real.norm_eq_abs,abs_of_pos (show 0 < ((2:ℝ)^n)⁻¹ by positivity)]
    at hx hy hk
  refine ⟨n+k,?_,?_,?_⟩
  · rw [pow_add]
    exact (inv_mul_le_iff₀ (by positivity)).mp hx
  · rw [pow_add]
    exact (inv_mul_le_iff₀ (by positivity)).mp hy
  rw [Nat.cast_add,← inv_mul_eq_div,mul_add]
  linarith only [hk]

theorem interpolation_unit_envelope (hα : 0 < α) (hC : 0 ≤ C)
    (hn : 256*interpolationFactor α C ≤ (2:ℝ)^n) (h : RationalInterpolation X 0 α C v) :
    UnitEnvelope X (interpolationFactor α C * (v+32+16*n)) := by
  intro a b ha hab hb x y
  have hh : (b:ℝ)-a ≤ dyadicSize 0 := by
    rw [dyadicSize,pow_zero,inv_one]
    exact_mod_cast (show b-a ≤ 1 by linarith)
  obtain ⟨m,hx,hy,hm⟩ := radius_rank_scaled x y n
  refine (h m 0 a b ha hab (by simpa) hh x y hx hy).trans ?_
  rw [enlargedBudget_eq,pow_zero,mul_one,Nat.cast_zero,add_zero]
  have hp := interpolationFactor_nonneg hα hC
  have he := mul_le_mul_of_nonneg_left hm hp
  have hs : 256*interpolationFactor α C*((‖x‖+‖y‖)/(2:ℝ)^n) ≤ ‖x‖+‖y‖ := by
    exact (mul_le_mul_of_nonneg_right hn (by positivity)).trans_eq (mul_div_cancel₀ _ (by positivity))
  linarith only [he,hs]

theorem UnitEnvelope.mono (h : UnitEnvelope X K) (hk : K ≤ H) : UnitEnvelope X H :=
  fun a b ha hab hb x y => (h a b ha hab hb x y).trans (add_le_add hk le_rfl)

theorem UnitEnvelope.linear (h : UnitEnvelope X K) (hk : 1 ≤ K) :
    LinearEnvelope X 0 1 K := by
  intro a b ha hab hb x y
  refine (h a b ha hab hb x y).trans ?_
  linarith only [mul_le_mul_of_nonneg_right hk (norm_nonneg x),
    mul_le_mul_of_nonneg_right hk (norm_nonneg y),norm_nonneg x,norm_nonneg y]

end FPP3
