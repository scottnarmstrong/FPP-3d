module

public import FPP3.Braids.SmallerRecord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Making the total price unit large while keeping the spatial unit small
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

theorem small_exchange_ratio (hc : 0 < C) (hK : 0 < K) (R : ℝ) :
    ∃ v : ℝ, 0 < v ∧ v ≤ 1 ∧ v*R^2 ≤ 1 ∧ v^((1:ℝ)/3) ≤ C/(2*K) := by
  let a := C/(2*K)
  have ha : 0 < a := by unfold a; positivity
  let v := min (1/(R^2+1)) (a^(((1:ℝ)/3)⁻¹))
  have hv : 0 < v := by unfold v; positivity
  have he : v*(R^2+1) ≤ 1 := (le_div_iff₀ (by positivity)).mp (min_le_left _ _)
  have h₀ := mul_nonneg hv.le (sq_nonneg R)
  refine ⟨v,hv,by linarith,by linarith,?_⟩
  exact (Real.rpow_le_rpow hv.le (min_le_right _ _) (by norm_num : (0:ℝ) ≤ 1/3)).trans_eq
    (Real.rpow_inv_rpow ha.le (by norm_num))

theorem exchange_magnitude (hu : 0 < s) (hK : 0 < K) (hC : 0 < C)
    (hu' : s^((1:ℝ)/3) ≤ C/(2*K)) (hk : 1/2 ≤ (N:ℝ)*s)
    (hl : C*s^((2:ℝ)/3) ≤ Q) :
    K ≤ (N:ℝ)*Q := by
  have hp := Real.rpow_pos_of_pos hu ((1:ℝ)/3)
  have hh : s^((2:ℝ)/3)*s^((1:ℝ)/3) = s := by
    rw [← Real.rpow_add hu,show (2:ℝ)/3+1/3 = 1 by norm_num,Real.rpow_one]
  apply le_of_mul_le_mul_right _ hp
  calc
    K*s^((1:ℝ)/3) ≤ C/2 := by
      linarith only [(le_div_iff₀ (by positivity)).mp hu']
    _ ≤ (N:ℝ)*s*C := by linarith only [mul_le_mul_of_nonneg_right hk hC.le]
    _ = (N:ℝ)*(C*s^((2:ℝ)/3))*s^((1:ℝ)/3) := by
      rw [mul_assoc (N:ℝ) (C*_ ),mul_assoc C,hh]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg _)) hp.le

theorem exchange_width (hu : 0 < s) (hQ : Q ≤ 1) (hW : W^2 = s*Q)
    (h : s*R^2 ≤ 1) : W*R ≤ 1 := by
  have he : (W*R)^2 ≤ 1 := by
    rw [mul_pow,hW]
    exact (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hu.le hQ) (sq_nonneg _)).trans h
  nlinarith only [he,sq_nonneg (W*R-1)]

end FPP3
