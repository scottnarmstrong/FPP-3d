module

public import FPP3.Braids.GatedCancellation
public import FPP3.Braids.InitialCancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common velocity budget over all scales down to the mesh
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


def MotionBudget (X : RationalField) (n : ℕ) (R v : ℝ) : Prop :=
  ∀ k : ℕ, k ≤ n → ∀ a b : ℚ, 0 ≤ a → a < b → b ≤ 1 →
    (b:ℝ) - a ≤ dyadicSize k → ∀ x y, ‖x‖ ≤ R → ‖y‖ ≤ R →
      |rationalError X a b x y| ≤ dyadicSize k * v^2

theorem dyadicSize_antitone : Antitone dyadicSize :=
  antitone_nat_of_succ_le fun k => by rw [dyadicSize_half]; linarith [dyadicSize_pos k]

theorem motion_whole (ht : 0 < t) (hs : t ≤ s) (hv : 0 ≤ v) (hd : 0 ≤ D)
    (h : D^2/(2*t) ≤ v*D + 2*s*v^2) : D ≤ 4*s*v := by
  have hh := (div_le_iff₀ (by positivity : 0 < 2*t)).mp h
  have hs' := ht.trans_le hs
  have he := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hs
    (by norm_num : (0:ℝ) ≤ 2)) (show 0 ≤ v*D+2*s*v^2 by positivity)
  have hl := hh.trans he
  by_contra! h₀
  have hp : 0 < D+2*s*v := by linarith only [h₀,hd,mul_nonneg hs'.le hv]
  have ha := mul_lt_mul_of_pos_left h₀ hp
  linarith only [ha,hl,sq_nonneg (s*v)]

theorem motion_piece (ht : 0 < t) (hs : t ≤ s) (hv : 0 ≤ v)
    (h : D^2/(2*t) ≤ 7*s*v^2) : D ≤ 4*s*v := by
  have hh := (div_le_iff₀ (by positivity : 0 < 2*t)).mp h
  have hs' := ht.trans_le hs
  have he := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hs
    (by norm_num : (0:ℝ) ≤ 2)) (show 0 ≤ 7*s*v^2 by positivity)
  by_contra! h₀
  have ha := pow_lt_pow_left₀ h₀ (by positivity : 0 ≤ 4*s*v) (by decide : 2 ≠ 0)
  linarith only [ha,hh,he,sq_nonneg (s*v)]

end FPP3
