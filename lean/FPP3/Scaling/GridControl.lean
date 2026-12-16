module

public import FPP3.Scaling.GridLinks
public import FPP3.Braids.RationalModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Open tests on a fixed grid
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

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {α B η ε : ℝ} {i u v : ScaleSite R k}

def GridPair (α : ℝ) (i j : ScaleSite R k) : Prop :=
  ‖gridNode i‖ ≤ (R:ℝ)+1 ∧ ‖gridNode j‖ ≤ (R:ℝ)+1 ∧
    α ≤ (gridTime j:ℝ) - gridTime i

noncomputable def gridCost (X : RationalField) (i j : ScaleSite R k) : ℝ :=
  rationalCost X (gridTime i) (gridTime j) (gridSpace i) (gridSpace j)

def GridControl (X : RationalField) (R k : ℕ) (α B η ε : ℝ) : Prop :=
  ∀ i j : ScaleSite R k, GridPair α i j →
    |gridCost X i j| < B ∧ ∀ u v : ScaleSite R k, GridPair α u v →
      dist (gridNode i) (gridNode u) ≤ η → dist (gridNode j) (gridNode v) ≤ η →
        |gridCost X u v - gridCost X i j| < ε

theorem GridPair.order {i j : ScaleSite R k} (h : GridPair α i j) (hα : 0 < α) :
    gridTime i < gridTime j := rational_gap_pos hα h.2.2

theorem gridCost_continuous {i j : ScaleSite R k} (h : GridPair α i j) (hα : 0 < α) :
    Continuous (fun X => gridCost X i j) :=
  rationalCost_continuous (h.order hα) _ _

theorem open_finite_tests {E I : Type*} [TopologicalSpace E] [Finite I]
    {F : E → I → Prop} (h : ∀ i, IsOpen {x | F x i}) : IsOpen {x | ∀ i, F x i} := by
  rw [Set.ofPred_forall]
  exact isOpen_iInter_of_finite h

theorem open_guard {E : Type*} [TopologicalSpace E] {F : E → Prop} {P : Prop}
    (h : P → IsOpen {x | F x}) : IsOpen {x | P → F x} := by
  by_cases hp : P
  · simpa only [hp,true_implies] using h hp
  simp [hp]

theorem gridControl_open (R k : ℕ) (hα : 0 < α) (B η ε : ℝ) :
    IsOpen {X | GridControl X R k α B η ε} := by
  unfold GridControl
  apply open_finite_tests
  intro i
  apply open_finite_tests
  intro j
  apply open_guard
  intro hij
  have hc := gridCost_continuous hij hα
  rw [Set.ofPred_and]
  refine (isOpen_lt hc.abs continuous_const).inter ?_
  apply open_finite_tests
  intro u
  apply open_finite_tests
  intro v
  apply open_guard
  intro huv
  exact open_guard fun _ => open_guard fun _ =>
    isOpen_lt ((gridCost_continuous huv hα).sub hc).abs continuous_const

theorem GridControl.mono {B' η' : ℝ} (h : GridControl X R k α B η ε)
    (hb : B ≤ B') (he : η' ≤ η) : GridControl X R k α B' η' ε :=
  fun i j hp => ⟨(h i j hp).1.trans_le hb,
    fun u v hq hu hv => (h i j hp).2 u v hq (hu.trans he) (hv.trans he)⟩

end FPP3
