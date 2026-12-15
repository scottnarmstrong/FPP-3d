module

public import FPP3.Braids.GenericGates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform price budget for compulsory entrances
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


theorem UnitEnvelope.stationary (h : UnitEnvelope X K) (ha : 0 ≤ a) (hab : a < b)
    (hb : b ≤ 1) (x : BraidSpace) : rationalCost X a b x x ≤ K + ‖x‖/8 := by
  have hh := (abs_le.mp (h a b ha hab hb x x)).2
  simp only [rationalError,kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,
    sub_zero] at hh
  linarith

theorem arrivalPrice_budget (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hK : 0 ≤ K) (hℓ : 0 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1)
    (p x : BraidSpace) :
    arrivalPrice X ℓ p a x ≤ ℓ*(‖x‖+‖p‖) + (K + ‖x‖/8) := by
  have hl := (abs_le.mp (startPenalty_lipschitz hℓ p x p)).2
  rw [startPenalty_center,sub_zero,dist_eq_norm] at hl
  have hp := hl.trans (mul_le_mul_of_nonneg_left (norm_sub_le x p) hℓ)
  rcases ht.1.eq_or_lt with he|ha
  · rw [← he,arrivalPrice_zero]
    exact hp.trans (le_add_of_nonneg_right (by positivity))
  have hh := arrivalPrice_chord hc hX hℓ p le_rfl ha x x
  rw [arrivalPrice_zero] at hh
  exact hh.trans (add_le_add hp (h.stationary le_rfl ha ht.2 x))

theorem departurePrice_budget (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hK : 0 ≤ K) (ht : a ∈ Icc (0:ℚ) 1) (x : BraidSpace) :
    departurePrice X a x ≤ K + ‖x‖/8 := by
  rcases ht.2.eq_or_lt with he|ha
  · rw [he,departurePrice_one]
    positivity
  have hh := departurePrice_chord hc hX ha le_rfl x x
  rw [departurePrice_one,add_zero] at hh
  exact hh.trans (h.stationary ht.1 ha le_rfl x)

theorem throughPrice_budget (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hK : 0 ≤ K) (hℓ : 0 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1)
    (p : BraidSpace) (hx : ‖x‖ ≤ R) :
    throughPrice X ℓ p a x ≤ ℓ*(R+‖p‖) + 2*K + R := by
  have hl := arrivalPrice_budget hc hX h hK hℓ ht p x
  have hr := departurePrice_budget hc hX h hK ht x
  rw [throughPrice]
  linarith only [hl,hr,norm_nonneg x,hx,mul_le_mul_of_nonneg_left hx hℓ]

end FPP3
