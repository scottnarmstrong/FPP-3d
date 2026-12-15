module

public import FPP3.Braids.CellDoubling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Multiplication of independent child moments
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {U V : Ω → ℝ}

theorem IntegralBound.prod (hi : IndepFun U V P) (hu : IntegralBound P U K)
    (hv : IntegralBound P V K) (hn : ∀ ω, 0 ≤ V ω) :
    IntegralBound P (fun ω => U ω * V ω) (K^2) := by
  have he : 0 ≤ ∫ ω, V ω ∂P := integral_nonneg hn
  refine ⟨hi.integrable_mul hu.1 hv.1,?_⟩
  change (∫ x, (U * V) x ∂P) ≤ K^2
  rw [hi.integral_mul_eq_mul_integral hu.1.aestronglyMeasurable hv.1.aestronglyMeasurable,pow_two]
  exact mul_le_mul hu.2 hv.2 he (he.trans hv.2)

theorem expCell_restrict (i : RationalStep) (p q : BraidSpace) (r R : ℝ) :
    expCell i p q r R ∘ restrictRational (stepStart i) (stepEnd i) = expCell i p q r R := by
  ext X
  unfold Function.comp expCell cellMaximum rationalCorrection
  rw [restrictRational_eq le_rfl le_rfl]

theorem expCell_indep (hi : RationalIndependent ν)
    (hd : Disjoint (Ioo (stepStart i) (stepEnd i)) (Ioo (stepStart j') (stepEnd j')))
    (p q x y : BraidSpace) (r R : ℝ) :
    IndepFun (expCell i p q r R) (expCell j' x y r R) (ν : Measure RationalField) := by
  have he := (two_restrictions hi hd).comp (expCell_continuous i p q r R).measurable
    (expCell_continuous j' x y r R).measurable
  rwa [expCell_restrict,expCell_restrict] at he

theorem splitCell_bound (hi : RationalIndependent ν) (hl : CellBound ν i r R K)
    (hr : CellBound ν (nextStep i) r R K) (k : BraidLabel) :
    IntegralBound (ν : Measure RationalField) (fun X => exp (R * splitCell i r k X)) (K^2) := by
  have hd : Disjoint (Ioo (stepStart i) (stepEnd i))
      (Ioo (stepStart (nextStep i)) (stepEnd (nextStep i))) :=
    disjoint_left.mpr fun _ hl hr => hl.2.not_ge hr.1.le
  have hh := IntegralBound.prod (expCell_indep hi hd 0 (labelPosition r k)
    (labelPosition r k) 0 r R) (hl _ _) (hr _ _) (expCell_nonneg _ _ _ _ _)
  simp only [splitCell,mul_add,exp_add]
  exact hh

end FPP3
