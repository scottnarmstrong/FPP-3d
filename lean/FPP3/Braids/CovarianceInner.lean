module

public import FPP3.Braids.StationaryL2
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Hilbert-space formula for covariance
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}
variable {Ω E : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    [TopologicalSpace E] [FirstCountableTopology E] {G : E → Ω → ℝ} {x₀ : E}

theorem covariance_inner {Y Z : Ω → ℝ} (hy : MemLp Y 2 P) (hz : MemLp Z 2 P) :
    covariance Y Z P = ⟪hy.toLp Y,hz.toLp Z⟫ -
      (∫ ω, Y ω ∂P) * (∫ ω, Z ω ∂P) := by
  rw [covariance_eq_sub hy hz,L2.inner_def]
  congr 1
  refine integral_congr_ae ?_
  filter_upwards [hy.coeFn_toLp,hz.coeFn_toLp] with ω h₁ h₂
  rw [Real.inner_apply,h₁,h₂]
  rfl

theorem stationary_covariance_continuous (hi : ∀ x, MemLp (G x) 2 P)
    (hd : ∀ x, IdentDistrib (G x) (G x₀) P P)
    (hc : ∀ᵐ ω ∂P, Continuous (fun x => G x ω)) :
    Continuous (fun x => covariance (G x₀) (G x) P) := by
  have he (x : E) := covariance_inner (hi x₀) (hi x)
  have hh (x : E) : covariance (G x₀) (G x) P =
      ⟪(hi x₀).toLp (G x₀),(hi x).toLp (G x)⟫ - (∫ ω, G x₀ ω ∂P) ^ 2 := by
    rw [he x,(hd x).integral_eq,pow_two]
  simp_rw [hh]
  exact (continuous_const.inner (stationary_L2_continuous hi hd hc)).sub continuous_const

end FPP3
