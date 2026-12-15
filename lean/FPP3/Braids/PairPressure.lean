module

public import FPP3.Braids.RowPressure
public import IsotropicVariance.Paper.Proofs.Profiles.RowEnergy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable exponential weights for free endpoints in a pair of cubes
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

abbrev PhysicalPairCost := Pt 2 × Pt 2 → ℝ

noncomputable def pairPressure (s Q R : ℝ) (p : CubePair 2) (v : PhysicalPairCost) : ℝ≥0∞ :=
  ⨆ z : pairDense p, ENNReal.ofReal
    (exp (R * (s - v (z.val.1.val,z.val.2.val)) / Q))

theorem pairPressure_measurable (s Q R : ℝ) (p : CubePair 2) :
    Measurable (pairPressure s Q R p) := by
  let : Countable (pairDense p) := (pairDense_countable p).to_subtype
  exact Measurable.iSup fun _ =>
    ((measurable_const.mul (measurable_const.sub (measurable_pi_apply _))).div_const _).exp.ennreal_ofReal

theorem pairPressure_le {B : ℝ≥0∞}
    (h : ∀ u ∈ p.first, ∀ w ∈ p.second,
      ENNReal.ofReal (exp (R * (s-v (u,w)) / Q)) ≤ B) :
    pairPressure s Q R p v ≤ B :=
  iSup_le (fun z => h _ z.val.1.property _ z.val.2.property)

end FPP3
