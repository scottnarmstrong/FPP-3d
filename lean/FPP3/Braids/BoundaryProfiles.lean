module

public import FPP3.Braids.ArrivalField
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Arrival and terminal profiles at every rational time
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


theorem arrivalField_continuous (ℓ : ℝ) (p : BraidSpace) : Continuous (arrivalField ℓ p) := by
  let c : C(BraidPair,BraidPair) := ⟨Prod.swap,continuous_swap⟩
  let g : BraidSlice := ⟨fun z => startPenalty ℓ p z.2,
    (startPenalty_continuous ℓ p).comp continuous_snd⟩
  refine continuous_pi fun i => ?_
  exact ((ContinuousMap.continuous_precomp c).comp (continuous_apply i)).add
    (continuous_const (y := g))

noncomputable def arrivalPrice (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (t : ℚ)
    (x : BraidSpace) : ℝ :=
  if ht : 0 < t then flatPrice (rationalStep 0 t ht) (arrivalField ℓ p X) x
  else startPenalty ℓ p x

noncomputable def departurePrice (X : RationalField) (t : ℚ) (x : BraidSpace) : ℝ :=
  if ht : t < 1 then flatPrice (rationalStep t 1 ht) X x else 0

theorem arrivalPrice_zero (X : RationalField) (ℓ : ℝ) (p x : BraidSpace) :
    arrivalPrice X ℓ p 0 x = startPenalty ℓ p x := dite_eq_right (lt_irrefl _)

theorem departurePrice_one (X : RationalField) (x : BraidSpace) :
    departurePrice X 1 x = 0 := dite_eq_right (lt_irrefl _)

theorem arrivalPrice_continuous (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p : BraidSpace) (t : ℚ) :
    Continuous (arrivalPrice X ℓ p t) := by
  change Continuous (fun x => arrivalPrice X ℓ p t x)
  by_cases ht : 0 < t
  · simp only [arrivalPrice,dite_eq_left ht]
    exact flatPrice_continuous (arrivalField_coercive hX hℓ p) _
  simp only [arrivalPrice,dite_eq_right ht]
  exact startPenalty_continuous _ _

theorem departurePrice_continuous (hX : GlobalEnvelope X) (t : ℚ) :
    Continuous (departurePrice X t) := by
  change Continuous (fun x => departurePrice X t x)
  by_cases ht : t < 1
  · simp only [departurePrice,dite_eq_left ht]
    exact flatPrice_continuous hX.coercive _
  simp only [departurePrice,dite_eq_right ht]
  exact continuous_const

theorem arrivalPrice_measurable (ℓ : ℝ) (p : BraidSpace) (t : ℚ) :
    Measurable (fun z : RationalField × BraidSpace => arrivalPrice z.1 ℓ p t z.2) := by
  by_cases ht : 0 < t
  · simp only [arrivalPrice,dite_eq_left ht]
    exact (flatPrice_measurable _).comp
      (((arrivalField_continuous ℓ p).measurable.comp measurable_fst).prodMk measurable_snd)
  simp only [arrivalPrice,dite_eq_right ht]
  exact (startPenalty_continuous _ _).measurable.comp measurable_snd

theorem departurePrice_measurable (t : ℚ) :
    Measurable (fun z : RationalField × BraidSpace => departurePrice z.1 t z.2) := by
  by_cases ht : t < 1
  · simp only [departurePrice,dite_eq_left ht]
    exact flatPrice_measurable _
  simp only [departurePrice,dite_eq_right ht]
  exact measurable_const

end FPP3
