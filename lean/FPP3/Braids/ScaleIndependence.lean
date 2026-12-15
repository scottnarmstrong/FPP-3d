module

public import FPP3.Braids.ScaleLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Preservation of independence under the second limit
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
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

theorem ScaleLimit.charFun {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    (h : ScaleLimit ρ μₙ μ) {F : RationalField → E} (hc : Continuous F)
    (L : StrongDual ℝ E) :
    Tendsto (fun j => charFunDual ((μₙ j : Measure RationalField).map F) L) atTop
      (𝓝 (charFunDual ((μ : Measure RationalField).map F) L)) :=
  (ProbabilityMeasure.tendsto_iff_forall_integral_rclike_tendsto ℂ).mp
    (ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ h.2.2.2 hc)
    (BoundedContinuousFunction.probCharDual L)

theorem ScaleLimit.rows {I : Type} [Fintype I] {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [SecondCountableTopology E] [MeasurableSpace E] [BorelSpace E]
    (h : ScaleLimit ρ μₙ μ) {F : I → RationalField → E} (hc : ∀ i, Continuous (F i))
    (hi : ∀ n : ℕ, iIndepFun F (μₙ n : Measure RationalField)) :
    iIndepFun F (μ : Measure RationalField) := by
  classical
  rw [iIndepFun_iff_charFunDual_pi (fun i => (hc i).measurable.aemeasurable)]
  intro L
  have he := tendsto_finsetProd Finset.univ (fun i _ =>
    h.charFun (hc i) (L.comp (.single ℝ (fun _ => E) i)))
  exact tendsto_nhds_unique (h.charFun (continuous_pi hc) L)
    (he.congr (fun j => (((iIndepFun_iff_charFunDual_pi
      (fun i => (hc i).measurable.aemeasurable)).mp (hi j)) L).symm))

theorem ScaleLimit.independent (h : ScaleLimit ρ μₙ μ) : RationalIndependent μ := by
  intro I _ α β hd
  refine observed_independence (fun i => (restrictRational_continuous (α i) (β i)).measurable)
    (e := rationalObservation) (.of_eval fun z => (rationalObservation_continuous z).measurable)
    rationalObservation_generates ?_
  intro s
  let G (X : RationalField) (z : s) := rationalObservation X z.val.2
  have hc : Continuous G := continuous_pi fun z => rationalObservation_continuous z.val.2
  exact h.rows (F := fun i => G ∘ restrictRational (α i) (β i))
    (fun i => hc.comp (restrictRational_continuous _ _))
    (fun n => ((h.2.2.1 n).2.2.2.1 I α β hd).comp (fun _ => G) (fun _ => hc.measurable))

end FPP3
