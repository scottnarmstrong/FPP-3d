module

public import FPP3.Braids.ThroughPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slack at a given cut and the optimal prefix and suffix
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


theorem FreeNear.through (hw : FreeNear X ℓ p τ₀ w)
    (hc : RationalComposes X) (hX : GlobalEnvelope X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) :
    throughPrice X ℓ p a (w a) ≤ freeMinimum X ℓ p + τ₀ := by
  have ha := (freeNear_iff_action hc h hℓ).mp hw
  exact (throughPrice_competitor hX (zero_le_one.trans hℓ) p ht ha).trans_eq
    (sub_add_cancel _ _)

theorem FreeNear.through_eq (hw : FreeNear X ℓ p 0 w)
    (hc : RationalComposes X) (hX : GlobalEnvelope X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) :
    throughPrice X ℓ p a (w a) = freeMinimum X ℓ p :=
  le_antisymm ((hw.through hc hX h hℓ ht).trans_eq (add_zero _))
    (freeMinimum_le_through hc hX h hℓ p _ ht)

theorem FreeNear.profiles (hw : FreeNear X ℓ p 0 w)
    (hc : RationalComposes X) (hX : GlobalEnvelope X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) :
    Arrives X ℓ p a (w a) w ∧ Departs X a (w a) w := by
  have ha := (freeNear_iff_action hc h hℓ).mp hw
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split ht.1 ht.2 ha
  have hl := arrivalPrice_competitor hX (zero_le_one.trans hℓ) p ht.1 hd
  have hr := departurePrice_competitor hX ht.2 he
  have hh := hw.through_eq hc hX h hℓ ht
  rw [throughPrice] at hh
  exact ⟨⟨rfl,hd.raise (by linarith only [hde,hr,hh])⟩,
    ⟨rfl,he.raise (by linarith only [hde,hl,hh])⟩⟩

theorem through_near_iff (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) :
    throughPrice X ℓ p a x ≤ freeMinimum X ℓ p + τ₀ ↔
      ∃ w, w a = x ∧ FreeNear X ℓ p τ₀ w := by
  constructor
  · intro hm
    obtain ⟨w,hw,ha⟩ := throughPrice_witness hc hX (zero_le_one.trans hℓ) p x ht
    exact ⟨w,hw,freeNear_of_action h hℓ (ha.raise (sub_le_sub hm le_rfl))⟩
  rintro ⟨w,rfl,hw⟩
  exact hw.through hc hX h hℓ ht

end FPP3
