module

public import FPP3.Braids.SlabWeightAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite pressure from free endpoint jumps in the normalized metric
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

theorem slab_pressure (hb : X.IsUpperBound b)
    (hs : 0 < s) (hW : 0 < W) (hWm : 4 * √2 * W ≤ s)
    (hR : 0 < R) (hQ : 0 < Q) (hN : 1 ≤ N)
    (hI : Integrable (chainReward X b N s Q R) X.P)
    (hL : (N : ℝ) * (-δ) ≤ ∫ ω, chainReward X b N s Q R ω ∂X.P)
    (hm : ∀ a, 0 ≤ m a) (hm' : Summable m) (h : FreeJumpBound X s W Q R m) :
    exp (-δ) ≤ ∑' a, m a := by
  obtain ⟨V,hV,hc,hi,he⟩ := exists_iIndep_slabTime_versions X hb
    (fun i : Fin N => chainSlab s 0 i) (pairwise_disjoint_interior_chainSlab hs 0 N)
  have hv (i : Fin N) : Measurable (V i) :=
    .of_eval fun p => (hV i).comp (measurable_id.prodMk measurable_const)
  obtain ⟨l,hl⟩ := exists_int_gt ((N:ℝ)*s/(4*W)+1)
  refine row_pressure hN hv hi (gridWeight_measurable s W Q R) hm
    (slab_weight_average hb hs.le hR hQ h he l) hm' ?_ hI hL
  filter_upwards [he] with ω hω
  exact chain_witness hb hs hW hWm Q R (fun i => V i ω) (fun i => hc i ω) ω hω hl.le

end FPP3
