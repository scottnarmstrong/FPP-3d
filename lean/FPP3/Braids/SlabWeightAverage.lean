module

public import FPP3.Braids.FreeJumpBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An expected increment bound for each admissible transition
-/

public section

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

theorem slab_weight_average (hb : X.IsUpperBound b) (hs : 0 ≤ s)
    (hR : 0 < R) (hQ : 0 < Q) (h : FreeJumpBound X s W Q R m)
    {V : Fin N → X.Ω → PhysicalPairCost}
    (he : ∀ᵐ ω ∂X.P, ∀ i : Fin N, ∀ u ∈ (chainSlab s 0 i).set, ∀ w ∈ (chainSlab s 0 i).set,
      V i ω (u,w) = X.slabTime b (chainSlab s 0 i) ω u w)
    (l : ℤ) (k : Fin N → BraidLabel) (hk : k ∈ rowSeqs N l s W) (i : Fin N) :
    (∫⁻ ω, gridWeight s W Q R i k (V i ω) ∂X.P) ≤ ENNReal.ofReal (m (increments k i)) := by
  classical
  have ht : W * zNorm (k i - pathPt 0 k i) ≤ s/2 := (Finset.mem_filter.mp hk).2 i
  obtain ⟨Z,hZ,hh⟩ := h i _ _ ht
  refine le_trans (lintegral_mono_ae ?_) hZ
  filter_upwards [he] with ω hω
  exact free_jump_dominates hb hs hR hQ ω (hω i) (hh ω)

end FPP3
