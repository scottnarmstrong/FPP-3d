module

public import FPP3.Braids.MeshLog
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A measurable simultaneous bound for all paths and centers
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


theorem unitEnvelope_closed (K : ℝ) : IsClosed {X | UnitEnvelope X K} := by
  unfold UnitEnvelope
  refine closed_all fun a => closed_all fun b => closed_all fun _ =>
    closed_all fun hab => closed_all fun _ => closed_all fun x => closed_all fun y => ?_
  exact isClosed_le ((rationalCost_continuous hab x y).sub continuous_const).abs continuous_const

theorem unitEnvelope_budget (X : RationalField) :
    ∃ n : ℕ, UnitEnvelope X ((n:ℝ)+1) ∨ ¬∃ m : ℕ, UnitEnvelope X ((m:ℝ)+1) := by
  by_cases h : ∃ m : ℕ, UnitEnvelope X ((m:ℝ)+1)
  · exact ⟨_,Or.inl h.choose_spec⟩
  exact ⟨0,Or.inr h⟩

noncomputable def unitBudget (X : RationalField) : ℝ := by
  classical
  exact (Nat.find (unitEnvelope_budget X) : ℝ)+1

theorem unitBudget_measurable : Measurable unitBudget := by
  classical
  have hm : MeasurableSet {X | ∃ m : ℕ, UnitEnvelope X ((m:ℝ)+1)} := by
    rw [Set.ofPred_exists]
    exact MeasurableSet.iUnion fun _ => (unitEnvelope_closed _).measurableSet
  have he : Measurable (fun X => Nat.find (unitEnvelope_budget X)) :=
    measurable_find unitEnvelope_budget fun i => (unitEnvelope_closed _).measurableSet.union hm.compl
  have hc : Measurable (fun n : ℕ => (n:ℝ)) := measurable_of_countable _
  exact (hc.comp he).add measurable_const

theorem one_le_unitBudget (X : RationalField) : 1 ≤ unitBudget X := by
  unfold unitBudget
  exact le_add_of_nonneg_left (Nat.cast_nonneg _)

theorem UnitEnvelope.budget (h : UnitEnvelope X K) : UnitEnvelope X (unitBudget X) := by
  classical
  have he : ∃ m : ℕ, UnitEnvelope X ((m:ℝ)+1) :=
    ⟨⌈K⌉₊,h.mono ((Nat.le_ceil _).trans (le_add_of_nonneg_right zero_le_one))⟩
  exact (Nat.find_spec (unitEnvelope_budget X)).resolve_right (not_not.mpr he)

theorem UnitEnvelope.unitBudget_le (h : UnitEnvelope X K) (hK : 0 ≤ K) :
    unitBudget X ≤ K+2 := by
  classical
  have he : UnitEnvelope X ((⌈K⌉₊:ℝ)+1) :=
    h.mono ((Nat.le_ceil _).trans (le_add_of_nonneg_right zero_le_one))
  have hs : (Nat.find (unitEnvelope_budget X) : ℝ) ≤ (⌈K⌉₊:ℝ) :=
    Nat.cast_le.mpr (Nat.find_min' _ (Or.inl he))
  unfold unitBudget
  linarith only [hs,Nat.ceil_lt_add_one hK]

theorem InterpolatedLimit.unit_budget (hν : InterpolatedLimit ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), UnitEnvelope X (unitBudget X) := by
  filter_upwards [hν.unit_envelope] with X hX
  obtain ⟨_,_,h⟩ := hX
  exact h.budget

end FPP3
