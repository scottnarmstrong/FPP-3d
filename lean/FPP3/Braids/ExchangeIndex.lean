module

public import FPP3.Braids.ShrinkClosePair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cube root of the number of short time units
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
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}
variable {f g : ℝ → ℝ}

noncomputable def exchangeIndex (u : ℚ) : ℝ := (1/(u:ℝ))^((1:ℝ)/3)

theorem exchangeIndex_pos (hu : 0 < u) : 0 < exchangeIndex u := by
  have ht : 0 < (u:ℝ) := by exact_mod_cast hu
  unfold exchangeIndex
  positivity

theorem exchangeIndex_cube (hu : 0 < u) : exchangeIndex u ^ 3 = 1/(u:ℝ) := by
  have ht : 0 < (u:ℝ) := by exact_mod_cast hu
  rw [exchangeIndex,← Real.rpow_mul_natCast (by positivity),
    show (1:ℝ)/3*((3:ℕ):ℝ)=1 by norm_num,Real.rpow_one]

theorem exchangeIndex_square (hu : 0 < u) :
    exchangeIndex u ^ 2 = 1/(u:ℝ)^((2:ℝ)/3) := by
  have ht : 0 < (u:ℝ) := by exact_mod_cast hu
  rw [exchangeIndex,← Real.rpow_mul_natCast (by positivity),
    show (1:ℝ)/3*((2:ℕ):ℝ)=2/3 by norm_num,Real.div_rpow zero_le_one ht.le,Real.one_rpow]

theorem exchangeIndex_lower (hu : 0 < u) (hs : 0 < s)
    (h : (u:ℝ) ≤ 1/s^3) : s ≤ exchangeIndex u := by
  have ht : 0 < (u:ℝ) := by exact_mod_cast hu
  have he : s^3 ≤ exchangeIndex u ^ 3 := by
    rw [exchangeIndex_cube hu,le_div_iff₀ ht,mul_comm]
    exact (le_div_iff₀ (by positivity)).mp h
  exact le_of_not_gt fun hh => (pow_lt_pow_left₀ hh (exchangeIndex_pos hu).le
    (by decide : (3:ℕ) ≠ 0)).not_ge he

theorem exchangeIndex_upper (hu : 0 < u) (ht : 1 ≤ exchangeIndex u)
    (hs : 0 < s) (hD : 0 < D) (h : (1/s^3)^γ/D ≤ (u:ℝ)) :
    exchangeIndex u ≤ D*(s^3)^γ := by
  have he := one_div_le_one_div_of_le (by positivity) h
  rw [Real.div_rpow zero_le_one (by positivity),Real.one_rpow] at he
  calc
    exchangeIndex u ≤ exchangeIndex u ^ 3 := by
      simpa only [pow_one] using pow_le_pow_right₀ ht (by decide : (1:ℕ) ≤ 3)
    _ = 1/(u:ℝ) := exchangeIndex_cube hu
    _ ≤ _ := he.trans_eq (by field_simp)

end FPP3
