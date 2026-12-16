module

public import FPP3.Orbit.BestTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Convergence of finite observations of a random minimum
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

variable {E : Type*} [TopologicalSpace E] [SeparableSpace E] [Nonempty E]
    {test : E → RealField → ℝ} {Y : RealField → ℝ} {i j : ℕ}

noncomputable def bestExpected (test : E → RealField → ℝ) (i : ℕ)
    (Q : ProbabilityMeasure RealField) : ℝ :=
  ∫ X, bestTest test i X ∂(Q : Measure RealField)

theorem bestExpected_continuous (V : ℝ → ProbabilityMeasure RealField)
    (hc : ∀ z, Continuous (test z)) (i : ℕ) :
    FollowsScale V (bestExpected test i ∘ V) (bestExpected test i) := by
  intro L Q _ hQ
  let G := BoundedContinuousFunction.ofNormedAddCommGroup (bestTest test i)
    (bestTest_continuous hc i) i (bestTest_bound _ _)
  exact ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp hQ G

theorem bestTest_integrable (hc : ∀ z, Continuous (test z))
    (i : ℕ) (Q : ProbabilityMeasure RealField) :
    Integrable (bestTest test i) (Q : Measure RealField) :=
  Integrable.of_bound (bestTest_continuous hc i).measurable.aestronglyMeasurable i
    (Eventually.of_forall (bestTest_bound _ _))

theorem bestExpected_mono (hc : ∀ z, Continuous (test z)) (hij : i ≤ j)
    (Q : ProbabilityMeasure RealField) : bestExpected test i Q ≤ bestExpected test j Q :=
  integral_mono (bestTest_integrable hc _ _) (bestTest_integrable hc _ _)
    (bestTest_mono _ hij)

theorem bestExpected_tendsto (hc : ∀ z, Continuous (test z))
    (hf : ∀ X, Continuous fun z => test z X) (hi : Integrable Y (ν : Measure RealField))
    (hY : ∀ᵐ X ∂(ν : Measure RealField), 0 ≤ Y X ∧
      (∀ z, test z X ≤ Y X) ∧ ∃ z, test z X = Y X) :
    Tendsto (fun j => bestExpected test j ν) atTop (𝓝 (∫ X, Y X ∂(ν : Measure RealField))) := by
  refine tendsto_integral_of_dominated_convergence (μ := (ν : Measure RealField))
    (F := fun n => bestTest test n) (f := Y) Y
    (fun n => (bestTest_integrable hc n ν).aestronglyMeasurable) hi ?_ ?_
  · intro j
    filter_upwards [hY] with X hx
    rw [Real.norm_eq_abs,abs_of_nonneg (bestTest_nonneg _ _ _)]
    exact bestTest_le hx.1 hx.2.1
  exact hY.mono fun X hx => bestTest_tendsto hx.1 (hf X) hx.2.1 hx.2.2

end FPP3
