module

public import FPP3.Braids.SeparationTest
public import FPP3.Braids.MarkedCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Borel versions of the events counted at each fixed radius
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}


def centerValid (r : ℚ) (y : MarkCenter) : Prop :=
  centerTime r y ∈ Icc (12*r) 1

def measuredMeeting (ℓ : ℝ) (p q : BraidSpace) (K B : ℝ) (r : ℚ) (W : ℝ)
    (y : MarkCenter) : Set RationalField :=
  {_X | centerValid r y} ∩ (measuredSeparation ℓ p q K (centerTime r y-12*r) ∩
    ((measuredSeparation ℓ p q K (centerTime r y-4*r))ᶜ ∩
      (measuredOutlier ℓ p K (centerTime r y-4*r) (centerPosition W y) (B*W))ᶜ))

theorem measurableSet_measuredMeeting (ℓ : ℝ) (p q : BraidSpace) (K B : ℝ)
    (r : ℚ) (W : ℝ) (y : MarkCenter) : MeasurableSet (measuredMeeting ℓ p q K B r W y) := by
  refine MeasurableSet.inter ?_ ((measurableSet_measuredSeparation _ _ _ _ _).inter
    ((measurableSet_measuredSeparation _ _ _ _ _).compl.inter
      (measurableSet_measuredOutlier _ _ _ _ _ _).compl))
  by_cases h : centerValid r y <;> simp [h]

theorem measuredMeeting_iff (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (hr : 0 < r) :
    X ∈ measuredMeeting ℓ p q K B r W y₀ ↔
      centerValid r y₀ ∧ MarkedMeeting X ℓ p q K B r W y₀ := by
  unfold measuredMeeting MarkedMeeting
  simp only [mem_inter_iff,mem_ofPred_eq,mem_compl_iff]
  refine and_congr_right fun hy => ?_
  have h₁ : centerTime r y₀-12*r ∈ Icc 0 1 :=
    ⟨sub_nonneg.mpr hy.1,by linarith only [hy.2,hr]⟩
  have h₂ : centerTime r y₀-4*r ∈ Icc 0 1 :=
    ⟨by linarith only [hy.1,hr],by linarith only [hy.2,hr]⟩
  rw [measuredSeparation_iff hX hu hℓ h₁,measuredSeparation_iff hX hu hℓ h₂,
    measuredOutlier_iff hX hu hℓ h₂]

end FPP3
