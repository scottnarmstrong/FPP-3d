module

public import FPP3.Braids.ResolutionGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite net comparison using admissible representatives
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

theorem colored_tail {I J : Type*} [Fintype J] {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsFiniteMeasure P] (tag : I → J) (F : I → Ω → ℝ)
    {E : Set Ω} (hK : 0 ≤ K) (h : ∀ i, P.real {ω | F i ω ≤ -v+D} ≤ K)
    (hg : ∀ᵐ ω ∂P, ω ∉ E → ∀ i j, tag i = tag j → |F i ω - F j ω| ≤ D) :
    P.real {ω | ∃ i, F i ω ≤ -v} ≤ P.real E + (Fintype.card J : ℝ) * K := by
  classical
  let A (j : J) : Set Ω :=
    if hj : ∃ i, tag i = j then {ω | F (Classical.choose hj) ω ≤ -v+D} else ∅
  have ha (j : J) : P.real (A j) ≤ K := by
    unfold A
    split
    · exact h _
    simpa using hK
  refine le_trans ?_ ((measureReal_union_le E (⋃ j, A j)).trans
    (add_le_add_right (finite_failure_union (Subset.refl _) ha) _))
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hg] with ω hω
  rintro ⟨i,hi⟩
  refine or_iff_not_imp_left.mpr fun he => mem_iUnion.mpr ⟨tag i,?_⟩
  have hh : ∃ l, tag l = tag i := ⟨i,rfl⟩
  unfold A
  rw [dite_eq_left hh]
  exact ((sub_le_iff_le_add'.mp (abs_le.mp
    (hω he (Classical.choose hh) i (Classical.choose_spec hh))).2).trans
    (add_le_add_left hi _))

end FPP3
