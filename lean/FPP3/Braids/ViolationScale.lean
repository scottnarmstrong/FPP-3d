module

public import FPP3.Braids.PriceSuppression
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform comparison to the unit price at nearby heights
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
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

theorem interpolated_violation (hν : ScaledModel ν ρ)
    (hρ : 0 < ρ) (hC : 0 ≤ C) (hK : 0 ≤ K) (hH : 0 < H)
    (hh : ∀ v : ℝ, 0 ≤ v →
      (ν : Measure RationalField).real {X | ¬ RationalInterpolation X o ρ C v} ≤ 5000*exp (-v))
    (hf : exp (-K*H^α) ≤ unitTail ν H)
    (ht : t ≤ s-24) :
    (ν : Measure RationalField).real (fastViolation o (3*H) s) ≤
      (5000*exp (-H))*unitTail ν H + violationBudget ρ C K α H * unitTail ν t := by
  let v := K*H^α+H
  have hv : 0 ≤ v := by unfold v; positivity
  refine (fast_violation_bound hν hρ hC (by positivity) hv (hh v hv) s).trans
    (add_le_add ?_ (mul_le_mul_of_nonneg_left (unitTail_antitone ν ht)
      (violationBudget_nonneg _ _ _ _ _)))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hf (show 0 ≤ 5000*exp (-H) by positivity))
  rw [mul_assoc,← Real.exp_add,show -v = -H + -K*H^α by unfold v; ring]

theorem uniform_violation (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ f : ℝ → ℝ, PowerBound f ∧ (∀ H, 0 ≤ f H) ∧ ∀ᶠ H : ℝ in atTop,
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → ∀ o : ℚ, ∀ s t : ℝ, t ≤ s-24 →
        (scaleLaw ν ρ i : Measure RationalField).real (fastViolation o (3*H) s) ≤
          (5000*exp (-H))*unitTail (scaleLaw ν ρ i) H +
            f H * unitTail (scaleLaw ν ρ i) t := by
  obtain ⟨K,α,hK,ha,hh⟩ := confined_tail hρ hr
  obtain ⟨C,hC,he⟩ := uniform_interpolation hρ (by linarith)
  refine ⟨_,powerBound_violationBudget hρ hC.le hK.le ha.le,violationBudget_nonneg _ _ _ _,?_⟩
  filter_upwards [hh,eventually_gt_atTop (0:ℝ)] with H hH h₀
  intro ν hν i hi o s t ht
  have hs := scale_model_step hν hr hi.1
  exact interpolated_violation hs hρ hC.le hK.le h₀ (he _ hs o)
    ((hH ν hν i hi).trans (unitTail_confined hs _ _)) ht

end FPP3
