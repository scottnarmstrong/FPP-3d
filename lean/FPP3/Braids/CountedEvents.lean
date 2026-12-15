module

public import FPP3.Braids.MeasuredMeeting
public import FPP3.Braids.InitialControl
public import FPP3.Braids.TestCovariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounded overlap against an arbitrary measurable event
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
variable {ι : Type*} {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {A₀ D₀ : Set Ω} {J₂ : ι → Set Ω} {G₀ : Finset ι}


open scoped Classical

omit [MeasurableSpace Ω] in
theorem eventTest_card (G : Finset ι) (D : Set Ω) (J : ι → Set Ω) (ω : Ω) :
    ∑ y ∈ G, eventTest (D ∩ J y) ω =
      ((G.filter fun y => ω ∈ J y).card:ℝ) * eventTest D ω := by
  have he (y : ι) : eventTest (D ∩ J y) ω =
      if ω ∈ J y then eventTest D ω else 0 := by
    simp only [eventTest_inter]
    split_ifs with h
    · rw [eventTest_mem h,mul_one]
    rw [eventTest_notMem h,mul_zero]
  simp_rw [he]
  rw [← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]

theorem counted_events (hD : MeasurableSet D₀) (hJ : ∀ y, MeasurableSet (J₂ y))
    (h : ∀ᵐ ω ∂μ, ((G₀.filter fun y => ω ∈ J₂ y).card:ℝ) ≤ C) :
    ∑ y ∈ G₀, μ.real (D₀ ∩ J₂ y) ≤ C * μ.real D₀ := by
  have hi (y : ι) (_ : y ∈ G₀) : Integrable (eventTest (D₀ ∩ J₂ y)) μ :=
    (eventTest_unit _).integrable (eventTest_measurable (hD.inter (hJ y)))
  have hi' : Integrable (eventTest D₀) μ :=
    (eventTest_unit _).integrable (eventTest_measurable hD)
  have he : ∀ᵐ ω ∂μ, ∑ y ∈ G₀, eventTest (D₀ ∩ J₂ y) ω ≤ C * eventTest D₀ ω := by
    filter_upwards [h] with ω hw
    rw [eventTest_card]
    exact mul_le_mul_of_nonneg_right hw (eventTest_unit D₀ ω).1
  have hh := integral_mono_ae (integrable_finsetSum _ hi) (hi'.const_mul C) he
  rw [integral_finsetSum _ hi,integral_const_mul,eventTest_integral _ hD] at hh
  simpa only [eventTest_integral _ (hD.inter (hJ _))] using hh

theorem marked_overlap (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hK : 0 ≤ K) (hB : 0 ≤ B)
    (hr : 0 < r) (hW : 0 < W) (p q : BraidSpace) (G : Finset MarkCenter) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      ((G.filter fun y => X ∈ measuredMeeting ℓ p q K B r W y).card:ℝ) ≤ markingCost B := by
  filter_upwards [hν.1.regular,hν.1.unit_budget] with X hX hu
  obtain ⟨w,hw⟩ := freeOptimizer_exists hX.1 hu hℓ p
  refine marked_count (q:=q) hr hW hB (hw.mono hK) ?_
  exact fun _ hy => ((measuredMeeting_iff hX hu hℓ hr).mp (Finset.mem_filter.mp hy).2).2

end FPP3
