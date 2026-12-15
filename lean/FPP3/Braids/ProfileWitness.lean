module

public import FPP3.Braids.ProfileCompetitors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Action minimizers attaining both profiles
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


def Arrives (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (t : ℚ)
    (x : BraidSpace) (w : RationalTrajectory) : Prop :=
  w t = x ∧ ActionLe X w (Icc 0 t) 0 t (arrivalPrice X ℓ p t x - initialPrice ℓ p w)

def Departs (X : RationalField) (t : ℚ) (x : BraidSpace) (w : RationalTrajectory) : Prop :=
  w t = x ∧ ActionLe X w (Icc t 1) t 1 (departurePrice X t x)

theorem arrivalPrice_witness (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (p x : BraidSpace) (ht : 0 ≤ a) : ∃ w, Arrives X ℓ p a x w := by
  rcases ht.eq_or_lt with rfl|ht
  · refine ⟨fun _ => x,rfl,?_⟩
    rw [arrivalPrice_zero,initialPrice,sub_self]
    exact action_self_zero _ _ _
  obtain ⟨y,hy⟩ := (arrivalPrice_attained hX hℓ p x ht).1
  obtain ⟨w,hw,he,ha⟩ := (rational_action_min hc ht y x _).mp le_rfl
  refine ⟨w,he,?_⟩
  rw [← hy,initialPrice,hw,add_sub_cancel_right]
  exact ha

theorem departurePrice_witness (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (x : BraidSpace) (ht : a ≤ 1) : ∃ w, Departs X a x w := by
  rcases ht.eq_or_lt with rfl|ht
  · exact ⟨fun _ => x,rfl,by rw [departurePrice_one]; exact action_self_zero _ _ _⟩
  obtain ⟨y,hy⟩ := (departurePrice_attained hX x ht).1
  obtain ⟨w,hw,_,ha⟩ := (rational_action_min hc ht x y _).mp hy.le
  exact ⟨w,hw,ha⟩

theorem Arrives.min_endpoint (hw : Arrives X ℓ p a x w) (hX : GlobalEnvelope X)
    (hℓ : 0 ≤ ℓ) (ht : 0 < a) :
    X (rationalStep 0 a ht) (w 0,x) + initialPrice ℓ p w = arrivalPrice X ℓ p a x := by
  have he := actionLe_link hw.2 (left_mem_Icc.mpr ht.le) (right_mem_Icc.mpr ht.le) ht
  rw [hw.1] at he
  exact le_antisymm (le_sub_iff_add_le.mp he) ((arrivalPrice_attained hX hℓ p x ht).2 ⟨w 0,rfl⟩)

theorem Departs.min_endpoint (hw : Departs X a x w) (hX : GlobalEnvelope X) (ht : a < 1) :
    X (rationalStep a 1 ht) (x,w 1) = departurePrice X a x := by
  have he := actionLe_link hw.2 (left_mem_Icc.mpr ht.le) (right_mem_Icc.mpr ht.le) ht
  rw [hw.1] at he
  exact le_antisymm he ((departurePrice_attained hX x ht).2 ⟨w 1,rfl⟩)

end FPP3
