module

public import FPP3.Braids.CenterCosts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cost of a weighted event covered by finitely many families
-/

public section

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
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}
variable {ι κ : Type*} {y₂ : MarkCenter} {K₀ : ℝ} {ν₀ : Measure Ω}
variable {μ : Measure Ω} [IsProbabilityMeasure μ] {f : Ω → ℝ} {D₀ : Set Ω}
variable {g₀ : ι → Ω → ℝ} {A₀ : ι → Set Ω} {J₂ : κ → ι → Set Ω} {S₀ : Finset κ}
variable {P₀ P₁ : RationalField → RationalTrajectory} {e₀ : BraidSpace}


theorem supported_integral_le (hi : Integrable f μ)
    (hf : ∀ ω, f ω ≤ C) (hD : ∀ ω, 0 < f ω → ω ∈ D₀) :
    ∫ ω, f ω ∂μ ≤ C * μ.real D₀ := by
  let D := toMeasurable μ D₀
  have hm := measurableSet_toMeasurable μ D₀
  have he : μ.real D = μ.real D₀ := congrArg ENNReal.toReal (measure_toMeasurable (μ:=μ) D₀)
  have hh (ω : Ω) : f ω ≤ C * eventTest D ω := by
    by_cases hw : ω ∈ D
    · rw [eventTest_mem hw,mul_one]
      exact hf ω
    rw [eventTest_notMem hw,mul_zero]
    exact le_of_not_gt fun h => hw (subset_toMeasurable μ D₀ (hD ω h))
  have hi' : Integrable (eventTest D) μ :=
    (eventTest_unit _).integrable (eventTest_measurable hm)
  have h := integral_mono hi (hi'.const_mul C) hh
  rwa [integral_const_mul,eventTest_integral _ hm,he] at h

theorem weighted_event_cost (hi : Integrable f μ) (hc : 0 ≤ C) (hf : ∀ ω, f ω ≤ C)
    {A : Set Ω} (hA : MeasurableSet A) (hD : ∀ ω ∈ A, 0 < f ω → ω ∈ D₀) :
    ∫ ω in A, f ω ∂μ ≤ C * μ.real D₀ := by
  rw [← integral_indicator hA]
  refine supported_integral_le (hi.indicator hA) ?_ ?_
  · intro ω
    by_cases hw : ω ∈ A
    · rw [indicator_of_mem hw]
      exact hf ω
    rw [indicator_of_notMem hw]
    exact hc
  intro ω hω
  by_cases hw : ω ∈ A
  · rw [indicator_of_mem hw] at hω
    exact hD ω hw hω
  rw [indicator_of_notMem hw] at hω
  exact (lt_irrefl _ hω).elim

theorem weighted_union_cost [Fintype ι] (hi : ∀ i, Integrable (g₀ i) μ)
    (hc : 0 ≤ C) (hf : ∀ i ω, g₀ i ω ≤ C) (hA : ∀ i, MeasurableSet (A₀ i))
    (hD : ∀ i, ∀ ω ∈ A₀ i, 0 < g₀ i ω → ω ∈ D₀ ∨ ∃ j ∈ S₀, ω ∈ J₂ j i)
    (hh : ∀ j ∈ S₀, ∑ i, μ.real (J₂ j i) ≤ K) :
    ∑ i, ∫ ω in A₀ i, g₀ i ω ∂μ ≤
      C * ((Fintype.card ι:ℝ) * μ.real D₀ + (S₀.card:ℝ)*K) := by
  have he (i : ι) : ∫ ω in A₀ i, g₀ i ω ∂μ ≤
      C * (μ.real D₀ + ∑ j ∈ S₀, μ.real (J₂ j i)) := by
    let D := ⋃ j ∈ S₀, J₂ j i
    refine (weighted_event_cost (D₀:=D₀ ∪ D) (hi i) hc (hf i) (hA i) ?_).trans
      (mul_le_mul_of_nonneg_left ((measureReal_union_le _ _).trans
        (add_le_add le_rfl (measureReal_biUnion_finset_le _ _))) hc)
    intro ω hω h
    exact (hD i ω hω h).imp_right (fun ⟨j,hj,h'⟩ => mem_iUnion₂_of_mem hj h')
  refine (Finset.sum_le_sum (fun i _ => he i)).trans ?_
  rw [← Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,
    nsmul_eq_mul,Finset.sum_comm]
  exact mul_le_mul_of_nonneg_left (add_le_add le_rfl
    ((Finset.sum_le_sum hh).trans_eq (by rw [Finset.sum_const,nsmul_eq_mul]))) hc

end FPP3
