module

public import FPP3.Braids.FlatSkeleton
public import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sample continuity and fixed marginals give Hilbert-space continuity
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

theorem stationary_L2_continuous (hi : ∀ x, MemLp (G x) 2 P)
    (hd : ∀ x, IdentDistrib (G x) (G x₀) P P)
    (hc : ∀ᵐ ω ∂P, Continuous (fun x => G x ω)) :
    Continuous (fun x => (hi x).toLp (G x)) := by
  have hu := ProbabilityTheory.MemLp.uniformIntegrable_of_identDistrib
    (by norm_num) (by norm_num) (hi x₀) hd
  rw [continuous_iff_continuousAt]
  intro x
  apply tendsto_iff_seq_tendsto.mpr
  intro u hu'
  have he : ∀ᵐ ω ∂P, Tendsto (fun n => G (u n) ω) atTop (𝓝 (G x ω)) :=
    hc.mono fun _ h => (h.tendsto x).comp hu'
  have ht := tendsto_Lp_finite_of_tendsto_ae (by norm_num) (by norm_num)
    (fun n => (hi (u n)).aestronglyMeasurable) (hi x) (hu.unifIntegrable.comp u) he
  rw [tendsto_iff_norm_sub_tendsto_zero]
  simp only [Function.comp_apply,← MemLp.toLp_sub,Lp.norm_toLp]
  exact (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp ht

end FPP3
