module

public import FPP3.Braids.ChainWitness
public import IsotropicVariance.Paper.Proofs.SlabComparison.SlabBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Free grid-cell rewards dominate their slab counterparts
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
variable {m : BraidLabel → ℝ}
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.Slab

def FreeJumpBound (X : Setting 2) (s W Q R : ℝ) (m : BraidLabel → ℝ) : Prop :=
  ∀ i : ℕ, ∀ k k' : BraidLabel, W * zNorm (k'-k) ≤ s/2 →
    ∃ Z : X.Ω → ℝ≥0∞, (∫⁻ ω, Z ω ∂X.P) ≤ ENNReal.ofReal (m (k'-k)) ∧
      ∀ ω, ∀ u ∈ (gridPair s W i k k').first, ∀ w ∈ (gridPair s W i k k').second,
        ENNReal.ofReal (exp (R * (s-X.passTime ω u w) / Q)) ≤ Z ω

theorem free_jump_dominates (hb : X.IsUpperBound b) (hs : 0 ≤ s)
    (hR : 0 < R) (hQ : 0 < Q) (ω : X.Ω)
    (he : ∀ u ∈ (chainSlab s 0 i).set, ∀ w ∈ (chainSlab s 0 i).set,
      v (u,w) = X.slabTime b (chainSlab s 0 i) ω u w)
    {Z : ℝ≥0∞}
    (hZ : ∀ u ∈ (gridPair s W i k k').first, ∀ w ∈ (gridPair s W i k k').second,
      ENNReal.ofReal (exp (R * (s-X.passTime ω u w) / Q)) ≤ Z) :
    pairPressure s Q R (gridPair s W i k k') v ≤ Z := by
  apply pairPressure_le
  intro u hu w hw
  have hh : X.passTime ω u w ≤ v (u,w) := by
    rw [he _ (gridPair_first_subset_chainSlab hs i k k' hu) _
      (gridPair_second_subset_chainSlab hs i k k' hw),← slabTime_gridPair X b s W i k k']
    exact SlabComparison.passageTime_le_slabTime _ hs _ (hb ω)
      (cubePair_first_subset_face₀ _ hu) (cubePair_second_subset_face₁ _ hw)
  refine le_trans ?_ (hZ _ hu _ hw)
  exact ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (sub_le_sub_left hh _) hR.le) hQ.le))

end FPP3
