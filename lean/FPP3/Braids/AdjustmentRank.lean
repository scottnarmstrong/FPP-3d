module

public import FPP3.Braids.NestedUnits
public import FPP3.Braids.PowerBound
public import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A dyadic rank and a uniform bound on the number of smaller boxes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}


noncomputable def guideCap (T : ℝ) : ℕ := ⌈exp (8*T)⌉₊

noncomputable def guideRank (T : ℝ) : ℕ := ⌈20*T⌉₊

theorem guideRank_power : PowerBound (fun T => (guideRank T:ℝ)) :=
  ((powerBound_const (by norm_num : (0:ℝ) ≤ 20)).mul powerBound_id).ceil

theorem guideRank_bound (T : ℝ) : exp (10*T) ≤ (2:ℝ)^(guideRank T) := by
  have hh : 1/2 ≤ log 2 := by linarith only [Real.log_two_gt_d9]
  have hl : 20*T ≤ (guideRank T:ℝ) := Nat.le_ceil _
  rw [← Real.rpow_natCast]
  rw [Real.rpow_def_of_pos (by norm_num),exp_le_exp]
  exact (by linarith only [hl] : 10*T ≤ (1/2)*(guideRank T:ℝ)).trans
    (mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg _))

theorem guideCap_bound (hT : 1 ≤ T) : (guideCap T:ℝ) ≤ exp (9*T) := by
  have hl : (guideCap T:ℝ) < exp (8*T)+1 := Nat.ceil_lt_add_one (exp_pos _).le
  have hh : 1 ≤ exp (8*T) := Real.one_le_exp_iff.mpr (by linarith only [hT])
  have he : 2 ≤ exp T := by linarith only [hT,Real.add_one_le_exp T]
  rw [show 9*T = 8*T+T by ring,exp_add]
  exact (by linarith only [hl,hh] : (guideCap T:ℝ) ≤ exp (8*T)*2).trans
    (mul_le_mul_of_nonneg_left he (exp_pos _).le)

theorem guideCap_failure (hT : 10 ≤ T) : (guideCap T:ℝ)*exp (-(10*T)) ≤ 1/10 := by
  refine (mul_le_mul_of_nonneg_right (guideCap_bound (by linarith only [hT] : 1 ≤ T))
    (exp_pos _).le).trans ?_
  rw [← exp_add,show 9*T + -(10*T) = -T by ring,exp_neg,← one_div]
  exact one_div_le_one_div_of_le (by norm_num)
    (by linarith only [hT,Real.add_one_le_exp T])

theorem guideCap_union (hδ : 0 < δ) :
    ∀ᶠ T : ℝ in atTop, (guideCap T:ℝ)^2 * (5000*exp (-(20*T))) ≤ δ := by
  have he := (powerBound_const (by norm_num : (0:ℝ) ≤ 5000)).exp_small
    (by norm_num : (0:ℝ) < 2) hδ
  filter_upwards [he,eventually_ge_atTop (1:ℝ)] with T ht hT
  refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Nat.cast_nonneg _)
    (guideCap_bound hT) 2) (by positivity)).trans ?_
  rw [← Real.exp_nat_mul,mul_left_comm,← exp_add]
  push_cast
  rwa [show 2*(9*T) + -(20*T) = -2*T by ring]

end FPP3
