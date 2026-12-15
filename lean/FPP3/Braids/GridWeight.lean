module

public import FPP3.Braids.PressureContinuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weights of deterministic steps and their bound along a physical minimizer
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {X : Setting 2} {a b C n D R W : ℝ} {i j : ℕ} {l : ℤ}
    {p : CubePair 2} {v : Pt 2 × Pt 2 → ℝ} {u w : Pt 2}
    {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs

noncomputable def gridWeight (s W Q R : ℝ) (i : Fin N) (k : Fin N → BraidLabel) :
    PhysicalPairCost → ℝ≥0∞ :=
  pairPressure s Q R (gridPair s W i (pathPt 0 k i) (k i))

theorem gridWeight_measurable (s W Q R : ℝ) (i : Fin N) (k : Fin N → BraidLabel) :
    Measurable (gridWeight s W Q R i k) := pairPressure_measurable _ _ _ _

theorem le_grid_pressure (hs : 0 ≤ s) (hW : 0 ≤ W)
    (Q R : ℝ) (hv : Continuous v) (ω : X.Ω)
    (he : ∀ u ∈ (chainSlab s 0 i).set, ∀ w ∈ (chainSlab s 0 i).set,
      v (u,w) = X.slabTime b (chainSlab s 0 i) ω u w)
    (hu : u ∈ gridCube s W 0 i k) (hw : w ∈ gridCube s W 0 (i+1) k') :
    ENNReal.ofReal (exp (R * (s-X.slabTime b (chainSlab s 0 i) ω u w) / Q)) ≤
      pairPressure s Q R (gridPair s W i k k') v := by
  have hu' := gridCube_subset_first s W hW i k k' hu
  have hw' := gridCube_subset_second s W hW i k k' hw
  rw [← he _ (gridPair_first_subset_chainSlab hs i k k' hu') _
    (gridPair_second_subset_chainSlab hs i k k' hw')]
  exact le_pairPressure _ _ _ hv hu' hw'

end FPP3
