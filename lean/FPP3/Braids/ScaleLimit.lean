module

public import FPP3.Braids.ScaledTight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regularity and symmetries of weak limits of the rescaled models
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
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

def ScaleLimit (ρ : ℝ) (μₙ : ℕ → ProbabilityMeasure RationalField)
    (μ : ProbabilityMeasure RationalField) : Prop :=
  0 < ρ ∧ ρ ≤ 1 ∧ (∀ n, ScaledModel (μₙ n) ρ) ∧ Tendsto μₙ atTop (𝓝 μ)

theorem ScaleLimit.open_bound (h : ScaleLimit ρ μₙ μ) {ζ : ℝ≥0∞}
    (ho : IsOpen A) (hh : ∀ᶠ n in atTop, (μₙ n : Measure RationalField) A ≤ ζ) :
    (μ : Measure RationalField) A ≤ ζ :=
  (ProbabilityMeasure.le_liminf_measure_open_of_tendsto h.2.2.2 ho).trans
    (liminf_le_of_frequently_le hh.frequently)

theorem ScaleLimit.regular (h : ScaleLimit ρ μₙ μ) :
    ∀ᵐ X ∂(μ : Measure RationalField), RegularField X := by
  apply ae_iff.mpr
  apply le_antisymm _ bot_le
  refine le_of_forall_gt_imp_ge_of_dense fun ε hε => ?_
  obtain ⟨K,hK,he,hh⟩ := scaled_compact h.1 h.2.1 hε
  refine (measure_mono ?_).trans (h.open_bound hK.isClosed.isOpen_compl
    (Eventually.of_forall fun n => hh _ (h.2.2.1 n)))
  exact fun _ hx hk => hx (he _ hk)

theorem ScaleLimit.preserves (h : ScaleLimit ρ μₙ μ) {F : RationalField → RationalField}
    (hc : Continuous F)
    (hh : ∀ n, MeasurePreserving F (μₙ n : Measure RationalField) (μₙ n : Measure RationalField)) :
    MeasurePreserving F (μ : Measure RationalField) (μ : Measure RationalField) := by
  have he := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ h.2.2.2 hc
  let : T2Space (ProbabilityMeasure RationalField) := ProbabilityMeasure.t2Space _
  have hm : μ.map F = μ := by
    refine tendsto_nhds_unique he ?_
    exact h.2.2.2.congr fun n => Subtype.ext (hh n).map_eq.symm
  exact ⟨hc.measurable,congrArg ProbabilityMeasure.toMeasure hm⟩

theorem ScaleLimit.stationary (h : ScaleLimit ρ μₙ μ) : RationalStationary μ :=
  fun s v => h.preserves (translateRational_continuous s v) fun n => (h.2.2.1 n).2.1 s v

theorem ScaleLimit.shear (h : ScaleLimit ρ μₙ μ) : RationalShearInvariant μ :=
  fun v => h.preserves (shearRational_continuous v) fun n => (h.2.2.1 n).2.2.1 v

end FPP3
