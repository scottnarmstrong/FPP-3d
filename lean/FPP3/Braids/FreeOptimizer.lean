module

public import FPP3.Braids.FreeMinimum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The minimum over all trajectories is attained at a unique path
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


theorem freeMinimum_le_action (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (p : BraidSpace)
    (hw : ActionLe X w (Icc 0 1) 0 1 D) :
    freeMinimum X ℓ p ≤ D + initialPrice ℓ p w := by
  refine ((freeMinimum_attained h hℓ p).2 (mem_range_self (w 0,w 1))).trans ?_
  exact add_le_add (actionLe_link hw (left_mem_Icc.mpr zero_le_one)
    (right_mem_Icc.mpr zero_le_one) zero_lt_one) le_rfl

theorem freeNear_of_action (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ)
    (hw : ActionLe X w (Icc 0 1) 0 1 (freeMinimum X ℓ p + τ₀ - initialPrice ℓ p w)) :
    FreeNear X ℓ p τ₀ w := by
  refine ⟨_,hw,?_⟩
  intro z d hd
  linarith only [freeMinimum_le_action h hℓ p hd]

theorem freeOptimizer_exists (hX : RationalComposes X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (p : BraidSpace) : ∃ w, FreeNear X ℓ p 0 w := by
  obtain ⟨⟨x,y⟩,he⟩ := (freeMinimum_attained h hℓ p).1
  obtain ⟨w,hw,_,hc⟩ := (rational_action_min hX (show (0:ℚ) < 1 by norm_num) x y
    (X unitStep (x,y))).mp le_rfl
  refine ⟨w,freeNear_of_action h hℓ (hc.raise ?_)⟩
  rw [initialPrice,hw,← he,add_zero]
  exact (le_sub_iff_add_le).mpr le_rfl

theorem freeNear_iff_action (hX : RationalComposes X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) :
    FreeNear X ℓ p τ₀ w ↔
      ActionLe X w (Icc 0 1) 0 1 (freeMinimum X ℓ p + τ₀ - initialPrice ℓ p w) := by
  refine ⟨?_,freeNear_of_action h hℓ⟩
  rintro ⟨c,hc,he⟩
  obtain ⟨⟨x,y⟩,hh⟩ := (freeMinimum_attained h hℓ p).1
  obtain ⟨z,hz,_,hd⟩ := (rational_action_min hX (show (0:ℚ) < 1 by norm_num) x y
    (X unitStep (x,y))).mp le_rfl
  have hp := he z _ hd
  simp only [initialPrice,hz] at hp
  rw [← hh]
  exact hc.raise (le_sub_iff_add_le.mpr hp)

theorem free_optimizer (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (p : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∃ w, FreeNear X ℓ p 0 w ∧
      ∀ z, FreeNear X ℓ p 0 z → (Icc (0:ℚ) 1).EqOn w z := by
  filter_upwards [hν.1.1,hν.unit_envelope,free_unique hν.perturbation hℓ p] with X hX he hu
  obtain ⟨_,_,h⟩ := he
  obtain ⟨w,hw⟩ := freeOptimizer_exists hX h hℓ p
  exact ⟨w,hw,fun z => hu w z hw⟩

end FPP3
