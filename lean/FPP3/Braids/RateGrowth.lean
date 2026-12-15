module

public import FPP3.Braids.UnitTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform linear and polynomial bounds on the unit rate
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
variable {η : ℝ} {i₀ : RationalStep}

def RateGrowth (I : ℝ → ℝ) (K α T : ℝ) : Prop :=
  Monotone I ∧ ∀ H : ℝ, T ≤ H → H/2 ≤ I H ∧ I H ≤ K*H^α

theorem unitRate_lower (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hi : NearRecord ν ρ i) (hH : 2 ≤ H) :
    H/2 ≤ unitRate (scaleLaw ν ρ i) H := by
  have he := unitTail_upper (scale_model_step hν hr hi.1) (show 0 ≤ H by linarith)
  rw [unitTail_eq hν hρ hr hi,← Real.exp_log (by norm_num : (0:ℝ) < 2),← exp_add,
    exp_le_exp] at he
  linarith only [he,hH,Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]

theorem rate_growth (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ K α T : ℝ, 0 < K ∧ 0 < α ∧ 2 ≤ T ∧
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → RateGrowth (unitRate (scaleLaw ν ρ i)) K α T := by
  obtain ⟨K,α,hK,ha,hh⟩ := confined_tail hρ hr
  obtain ⟨T,ht⟩ := eventually_atTop.1 hh
  refine ⟨K,α,max 2 T,hK,ha,le_max_left _ _,?_⟩
  intro ν hν i hi
  refine ⟨unitRate_mono hν hρ hr hi,?_⟩
  intro H hH
  obtain ⟨h₁,h₂⟩ := max_le_iff.mp hH
  have he := (ht H h₂ _ hν i hi).trans (unitTail_confined (scale_model_step hν hr hi.1) _ _)
  rw [unitTail_eq hν hρ hr hi,exp_le_exp] at he
  exact ⟨unitRate_lower hν hρ hr hi h₁,by linarith only [he]⟩

end FPP3
