module

public import FPP3.Braids.RowTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential tails for resampling one restricted field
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
open IsotropicVariance.Infra.EfronStein
variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
    {P : Measure Ω} {Q₀ : Measure Ξ} {U : Ω → ℝ}

theorem preserving_failure [IsProbabilityMeasure P] [IsProbabilityMeasure Q₀]
    {T : Ω → Ξ} (ht : MeasurePreserving T P Q₀) {A : Ξ → Prop}
    (hm : MeasurableSet {ξ | A ξ}) (hh : Q₀.real {ξ | ¬ A ξ} ≤ K) :
    P.real {ω | ¬ A (T ω)} ≤ K :=
  (congrArg ENNReal.toReal (ht.measure_preimage hm.compl.nullMeasurableSet)).trans_le hh

noncomputable def refreshGap (τ : ℕ → ℚ) (j : Fin N)
    (z : (Fin N → RationalField) × RationalField) : ℝ :=
  rowPrice τ z.1 - rowPrice τ (Function.update z.1 j z.2)

theorem refreshGap_measurable (τ : ℕ → ℚ) (j : Fin N) : Measurable (refreshGap τ j) :=
  ((rowPrice_measurable τ N).comp measurable_fst).sub
    ((rowPrice_measurable τ N).comp measurable_update')

theorem refresh_tail (h : ScaledModel ν ρ) (ht : UniformRowTail ρ A)
    (hτ : UnitSteps τ N) (hA : 0 ≤ A) (hv : 0 ≤ v) (i : Fin N) :
    ((Measure.pi (slabLaw ν τ N)).prod (slabLaw ν τ N i)).real
      {z | rowAmplitude A*(log N+32)*(1+v) < |refreshGap τ i z|} ≤ 10000*exp (-v) := by
  have hN := Nat.zero_lt_of_lt i.isLt
  have hh := ht ν h τ N hτ hN v hv
  have hm := (RowControl.closed hτ.1 N A (v+log N)).measurableSet
  have hg := failure_pair
    (preserving_failure (measurePreserving_fst (ν := slabLaw ν τ N i)) hm hh)
    (preserving_failure (measurePreserving_update_fin (slabLaw ν τ N) i) hm hh)
  refine (measureReal_mono ?_).trans (hg.trans_eq (by ring))
  rintro z hz ⟨hl,hr⟩
  exact not_lt_of_ge (rowPrice_log hl hr hτ hA hv i
    (fun j hj => (Function.update_of_ne hj _ _).symm)) hz

end FPP3
