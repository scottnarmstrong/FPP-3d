module

public import FPP3.Braids.HatSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial integrability under the common envelope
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}


theorem PowerBound.majorant (hf : PowerBound f) (hc : Continuous f) :
    ∃ (C : ℝ) (n : ℕ), 1 ≤ C ∧ ∀ t : ℝ, 1 ≤ t → |f t| ≤ C*t^n := by
  obtain ⟨α,_,hh⟩ := hf.abs
  obtain ⟨n,hn⟩ := exists_nat_ge α
  obtain ⟨T,ht⟩ := eventually_atTop.1 hh
  obtain ⟨B,hb⟩ := ((isCompact_Icc (a := (1:ℝ)) (b := T)).image hc.abs).bddAbove
  refine ⟨max 1 B,n,le_max_left _ _,?_⟩
  intro t ht'
  have he := le_max_left (1:ℝ) B
  rcases le_total T t with h|h
  · have hl := (ht t h).2.trans (Real.rpow_le_rpow_of_exponent_le ht' hn)
    rw [Real.rpow_natCast] at hl
    exact hl.trans (le_mul_of_one_le_left (by positivity) he)
  have hc' : |f t| ≤ B := hb ⟨t,⟨ht',h⟩,rfl⟩
  exact (hc'.trans (le_max_right _ _)).trans
    (le_mul_of_one_le_right (zero_le_one.trans he) (one_le_pow₀ ht'))

theorem InterpolatedLimit.budget_power (hν : InterpolatedLimit ν) (hf : PowerBound f)
    (hc : Continuous f) :
    Integrable (fun X => f (unitBudget X)) (ν : Measure RationalField) := by
  obtain ⟨C,n,_,hh⟩ := hf.majorant hc
  refine ((hν.unitBudget_pow n).const_mul C).mono'
    (hc.measurable.comp unitBudget_measurable).aestronglyMeasurable (ae_of_all _ ?_)
  intro X
  rw [Real.norm_eq_abs]
  exact hh _ (one_le_unitBudget X)

theorem InterpolatedLimit.budget_memLp (hν : InterpolatedLimit ν) (hf : PowerBound f)
    (hc : Continuous f) :
    MemLp (fun X => f (unitBudget X)) 2 (ν : Measure RationalField) :=
  (memLp_two_iff_integrable_sq (hc.measurable.comp unitBudget_measurable).aestronglyMeasurable).mpr
    (hν.budget_power (hf.pow 2) (hc.pow 2))

theorem freeControl_memLp (hν : InterpolatedLimit ν) (hR : 0 ≤ R) :
    MemLp (fun X => freeControl (unitBudget X) R) 2 (ν : Measure RationalField) := by
  refine hν.budget_memLp (powerBound_id.free (powerBound_const hR)) ?_
  unfold freeControl freeRadius actionModulus confinementRadius
  fun_prop

end FPP3
