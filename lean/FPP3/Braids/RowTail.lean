module

public import FPP3.Braids.RowLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling all coordinates under the product law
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
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}

def UniformRowTail (ρ A : ℝ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
    ∀ (τ : ℕ → ℚ) (N : ℕ), UnitSteps τ N → 0 < N → ∀ v : ℝ, 0 ≤ v →
      (Measure.pi (slabLaw ν τ N)).real {F | ¬ RowControl τ F A (v+log N)} ≤ 5000*exp (-v)

theorem rowControl_tail (h : ScaledModel ν ρ) (hτ : UnitSteps τ N) (hN : 0 < N)
    (hv : 0 ≤ v)
    (hh : ∀ o : ℚ, ∀ t : ℝ, 0 ≤ t →
        (ν : Measure RationalField).real {X | ¬ RationalInterpolation X o ρ C t} ≤
          5000*exp (-t)) :
    (Measure.pi (slabLaw ν τ N)).real
      {F | ¬ RowControl τ F (interpolationFactor ρ C) (v+log N)} ≤ 5000*exp (-v) := by
  let D (j : Fin N) := {X | ¬ RationalInterpolation X (τ j.val) ρ C (v+log N)}
  have hn := log_nonneg (by exact_mod_cast hN : (1:ℝ) ≤ N)
  have he (j : Fin N) := hh (τ j.val) _ (add_nonneg hv hn)
  have ht := row_law h.2.2.2.1 hτ.1 N
  have hm : MeasurableSet {F : Fin N → RationalField |
      ¬ RowControl τ F (interpolationFactor ρ C) (v+log N)} :=
    (RowControl.closed hτ.1 N _ _).measurableSet.compl
  rw [measureReal_def,← ht.map_eq,Measure.map_apply ht.measurable hm]
  refine (finite_failure_union (A := D) ?_ he).trans_eq ?_
  · intro X hX
    by_contra hf
    apply hX
    intro j
    have hu : RationalInterpolation X (τ j.val) ρ C (v+log N) :=
      of_not_not fun h' => hf (mem_iUnion.mpr ⟨j,h'⟩)
    have hj := hτ.1 (Nat.lt_succ_self j.val)
    exact (hu.step hj (hτ.2 _ j.isLt)).restrict hj
  · have hh' : 0 < (N:ℝ) := by exact_mod_cast hN
    rw [Fintype.card_fin,neg_add,exp_add,exp_neg (log _),exp_log hh']
    field_simp

theorem uniform_row_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ A : ℝ, 0 ≤ A ∧ UniformRowTail ρ A := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ hr
  exact ⟨_,interpolationFactor_nonneg hρ hC.le,fun ν hν _ _ hτ hN _ hv =>
    rowControl_tail hν hτ hN hv (hh ν hν)⟩

end FPP3
