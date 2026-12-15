module

public import FPP3.Braids.ProfileMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common chord comparison for both kinds of boundary profile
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


theorem MotionBudget.lower (h : MotionBudget X n R v) (hk : k ≤ n)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) (hs : (b:ℝ)-a ≤ dyadicSize k)
    (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    -(dyadicSize k * v^2) ≤ rationalCost X a b x y := by
  rcases hab.eq_or_lt with rfl|hab
  · rw [rationalCost,dite_eq_right (lt_irrefl _)]
    exact neg_nonpos.mpr (mul_nonneg (dyadicSize_pos _).le (sq_nonneg _))
  have hh := h.kinetic_upper hk ha hab hb hs hx hy
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have he : 0 ≤ kinetic ((b:ℝ)-a) x y := by unfold kinetic; positivity
  linarith only [hh,he]

theorem MotionBudget.upper (h : MotionBudget X n R v) (hk : k ≤ n)
    (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1)
    (ht : dyadicSize k/2 ≤ (b:ℝ)-a) (hs : (b:ℝ)-a ≤ dyadicSize k)
    (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) (hd : dist x y ≤ D) :
    rationalCost X a b x y ≤ D^2/dyadicSize k + dyadicSize k*v^2 := by
  have hh := (abs_le.mp (h k hk a b ha hab hb hs _ _ hx hy)).2
  have he : kinetic ((b:ℝ)-a) x y ≤ D^2/dyadicSize k :=
    div_le_div₀ (sq_nonneg _) (pow_le_pow_left₀ dist_nonneg hd _)
      (dyadicSize_pos _) (by linarith only [ht])
  unfold rationalError at hh
  linarith only [hh,he]

noncomputable def profileAllowance (k : ℕ) (v D : ℝ) : ℝ :=
  2*dyadicSize k*v^2 + (D+arcMotion k v)^2/dyadicSize k + v*(D+arcMotion k v)

theorem arcMotion_nonneg (k : ℕ) (hv : 0 ≤ v) : 0 ≤ arcMotion k v := by
  have hh := dyadicSize_pos k
  unfold arcMotion
  positivity

theorem profileAllowance_large (k : ℕ) (hv : 0 ≤ v) (hD : 0 ≤ D) :
    2*dyadicSize k*v^2 + (D+arcMotion k v)^2/dyadicSize k ≤ profileAllowance k v D := by
  rw [profileAllowance]
  exact le_add_of_nonneg_right (mul_nonneg hv (add_nonneg hD (arcMotion_nonneg k hv)))

theorem profileAllowance_small (k : ℕ) (v D : ℝ) :
    2*dyadicSize k*v^2 + v*(D+arcMotion k v) ≤ profileAllowance k v D := by
  rw [profileAllowance]
  exact add_le_add (le_add_of_nonneg_right (div_nonneg (sq_nonneg _) (dyadicSize_pos _).le)) le_rfl

end FPP3
