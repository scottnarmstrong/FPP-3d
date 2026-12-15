module

public import FPP3.Braids.RecordLevels
public import Mathlib.Probability.IdentDistribIndep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent corrections and their joint comparison law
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
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}

noncomputable def correctionRV (i : RationalStep) (p : BraidPair) (X : RationalField) : ℝ :=
  rationalCorrection i X p

theorem correctionRV_continuous (i : RationalStep) (p : BraidPair) :
    Continuous (correctionRV i p) :=
  (rationalCorrection_continuous i).comp (continuous_id.prodMk continuous_const)

theorem correctionRV_zero (i : RationalStep) : correctionRV i 0 = rationalOrigin i := by
  ext X
  change X i 0 - kinetic (stepSize i) 0 0 = X i 0
  simp [kinetic]

theorem correctionRV_restrict (i : RationalStep) (p : BraidPair) :
    correctionRV i p ∘ restrictRational (stepStart i) (stepEnd i) = correctionRV i p := by
  ext X
  unfold Function.comp correctionRV rationalCorrection
  rw [restrictRational_eq le_rfl le_rfl]

theorem correctionRV_indep (hi : RationalIndependent ν)
    (hd : stepEnd i ≤ stepStart j') (p q : BraidPair) :
    IndepFun (correctionRV i p) (correctionRV j' q) (ν : Measure RationalField) := by
  have he : Disjoint (Ioo (stepStart i) (stepEnd i)) (Ioo (stepStart j') (stepEnd j')) :=
    disjoint_left.mpr fun _ hl hr => hl.2.not_ge (hd.trans hr.1.le)
  have hh := (two_restrictions hi he).comp (correctionRV_continuous i p).measurable
    (correctionRV_continuous j' q).measurable
  rwa [correctionRV_restrict,correctionRV_restrict] at hh

theorem correctionRV_law (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (i : RationalStep) (p : BraidPair) :
    IdentDistrib (correctionRV i p) (rationalOrigin i)
      (ν : Measure RationalField) (ν : Measure RationalField) := by
  obtain ⟨v,w,he⟩ := correction_origin_map i p.1 p.2
  have hh := affineRational_preserves ht hs v w
  have hu : correctionRV i p = rationalOrigin i ∘ affineRational v w := funext he
  refine ⟨(correctionRV_continuous i p).measurable.aemeasurable,
    (rationalOrigin_continuous i).measurable.aemeasurable,?_⟩
  rw [hu,← Measure.map_map (rationalOrigin_continuous i).measurable hh.measurable,hh.map_eq]

theorem correction_sum_law (hν : ScaledModel ν ρ)
    (hd : stepEnd i ≤ stepStart j') (p q : BraidPair) (v : ℝ) :
    (ν : Measure RationalField).real {X | rationalCorrection i X p + rationalCorrection j' X q ≤ v} =
    (ν : Measure RationalField).real {X | rationalOrigin i X + rationalOrigin j' X ≤ v} := by
  have hh := correctionRV_law hν.2.1 hν.2.2.1
  have hi := correctionRV_indep hν.2.2.2.1 hd
  have hz := hi 0 0
  rw [correctionRV_zero,correctionRV_zero] at hz
  have hp := (hh i p).prodMk (hh j' q) (hi p q) hz
  have hm : MeasurableSet {z : ℝ × ℝ | z.1+z.2 ≤ v} :=
    (isClosed_le (continuous_fst.add continuous_snd) continuous_const).measurableSet
  exact congrArg ENNReal.toReal (hp.measure_mem_eq hm)

end FPP3
