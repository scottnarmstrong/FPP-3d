module

public import FPP3.Braids.PriceBarrier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The infinite-penalty limit at each center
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


theorem freeMinimum_le_flat (h : UnitEnvelope X K) (hc : RationalCoercive X)
    (hℓ : 1 ≤ ℓ) (p : BraidSpace) : freeMinimum X ℓ p ≤ unitFlat p X := by
  obtain ⟨y,hy⟩ := (flat_attained hc unitStep p).1
  refine ((freeMinimum_attained h hℓ p).2 (mem_range_self (p,y))).trans_eq ?_
  rw [freeEndpoint,startPenalty_center,add_zero]
  exact hy

theorem flat_le_freeMinimum (hc : RationalCoercive X) (hℓ : 1 ≤ ℓ)
    (hm : freeEndpoint X ℓ p (x,y) = freeMinimum X ℓ p) :
    unitFlat x X ≤ freeMinimum X ℓ p := by
  rw [← hm]
  exact ((flat_attained hc unitStep x).2 ⟨y,rfl⟩).trans
    (le_add_of_nonneg_right (startPenalty_nonneg (zero_le_one.trans hℓ) p x))

theorem freeMinimum_tendsto (h : UnitEnvelope X K) (hK : 1 ≤ K) (hc : RationalCoercive X)
    (p : BraidSpace) : Tendsto (fun ℓ => freeMinimum X ℓ p) atTop (𝓝 (unitFlat p X)) := by
  refine Metric.tendsto_nhds.mpr fun ε hε => ?_
  obtain ⟨δ,hδ,he⟩ := Metric.continuousAt_iff.mp
    ((flatPrice_continuous hc unitStep).continuousAt (x := p)) ε hε
  filter_upwards [eventually_ge_atTop (1:ℝ),
    eventually_gt_atTop (8*(2*K+2*‖p‖+5)/priceBarrier δ)] with ℓ hℓ h₀
  obtain ⟨⟨x,y⟩,hm⟩ := (freeMinimum_attained h hℓ p).1
  have hn := minimizingEndpoint_near h hK (le_refl ‖p‖) hδ hℓ h₀ hm
  have hh : dist (unitFlat x X) (unitFlat p X) < ε := he hn
  rw [Real.dist_eq,abs_lt] at hh ⊢
  exact ⟨hh.1.trans_le (sub_le_sub (flat_le_freeMinimum hc hℓ hm) le_rfl),
    (sub_nonpos.mpr (freeMinimum_le_flat h hc hℓ p)).trans_lt hε⟩

theorem InterpolatedLimit.steep (hν : InterpolatedLimit ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ p : BraidSpace,
      Tendsto (fun ℓ => freeMinimum X ℓ p) atTop (𝓝 (unitFlat p X)) := by
  obtain ⟨_,_,_,_,_,_,hp,_⟩ := hν.1
  filter_upwards [hν.unit_budget,rational_coercive hp] with X hX he
  exact freeMinimum_tendsto hX (one_le_unitBudget X) he

end FPP3
