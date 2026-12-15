module

public import FPP3.Braids.ThroughNear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dynamic inequalities for the two boundary profiles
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


theorem arrivalPrice_extend (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (p : BraidSpace) (ha : 0 ≤ a) (hab : a ≤ b) (hw : ActionLe X w (Icc a b) a b D) :
    arrivalPrice X ℓ p b (w b) ≤ arrivalPrice X ℓ p a (w a) + D := by
  obtain ⟨z,hz⟩ := arrivalPrice_witness hc hX hℓ p (w a) ha
  have he := actionLe_splice hc ha hab hz.1 hz.2 hw le_rfl
  have hh := arrivalPrice_competitor hX hℓ p (ha.trans hab) he
  simp only [pathSplice_right hz.1 hab,initialPrice,pathSplice_left _ _ _ ha] at hh
  linarith only [hh]

theorem departurePrice_extend (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (hab : a ≤ b) (hb : b ≤ 1) (hw : ActionLe X w (Icc a b) a b D) :
    departurePrice X a (w a) ≤ D+departurePrice X b (w b) := by
  obtain ⟨z,hz⟩ := departurePrice_witness hc hX (w b) hb
  have he := actionLe_splice hc hab hb hz.1.symm hw hz.2 le_rfl
  have hh := departurePrice_competitor hX (hab.trans hb) he
  rwa [pathSplice_left _ _ _ hab] at hh

theorem arrivalPrice_chord (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (p : BraidSpace) (ha : 0 ≤ a) (hab : a < b) (x y : BraidSpace) :
    arrivalPrice X ℓ p b y ≤ arrivalPrice X ℓ p a x + rationalCost X a b x y := by
  obtain ⟨w,hw,hz,he⟩ := (rational_action_min hc hab x y _).mp le_rfl
  have hh := arrivalPrice_extend hc hX hℓ p ha hab.le he
  rwa [hw,hz,← rationalCost_apply X hab] at hh

theorem departurePrice_chord (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (hab : a < b) (hb : b ≤ 1) (x y : BraidSpace) :
    departurePrice X a x ≤ rationalCost X a b x y + departurePrice X b y := by
  obtain ⟨w,hw,hz,he⟩ := (rational_action_min hc hab x y _).mp le_rfl
  have hh := departurePrice_extend hc hX hab.le hb he
  rwa [hw,hz,← rationalCost_apply X hab] at hh

end FPP3
