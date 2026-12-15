module

public import FPP3.Braids.GridWeight
public import FPP3.Braids.RewardFactor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A pointwise label witness from the constrained minimizing chain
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

theorem chain_witness (hb : X.IsUpperBound b)
    (hs : 0 < s) (hW : 0 < W) (hWm : 4 * √2 * W ≤ s)
    (Q R : ℝ) (V : Fin N → PhysicalPairCost) (hc : ∀ i, Continuous (V i))
    (ω : X.Ω) (he : ∀ i : Fin N, ∀ u ∈ (chainSlab s 0 i).set, ∀ w ∈ (chainSlab s 0 i).set,
      V i (u,w) = X.slabTime b (chainSlab s 0 i) ω u w)
    (hl : (N : ℝ) * s / (4 * W) + 1 ≤ l) :
    ∃ k ∈ rowSeqs N l s W, ENNReal.ofReal (exp (chainReward X b N s Q R ω)) ≤
      ∏ i : Fin N, gridWeight s W Q R i k (V i) := by
  refine ⟨jSeq X b N s W ω,jSeq_mem X hb hs hW hWm hl ω,?_⟩
  let z := lexMinimizer b (X.ρ ω) N s 0
  have hh : X.F b N s 0 ω = ∑ i : Fin N, X.slabTime b (chainSlab s 0 i) ω
      (z i.castSucc) (z i.succ) :=
    (Paper.isLexLeastMinimizer_lexMinimizer b (X.isValidChain ω hs.le) N 0).2.1.symm
  rw [chainReward,hh,reward_factor]
  refine Finset.prod_le_prod (fun i _ => ?_)
  rw [gridWeight,pathPt_jSeq X b hs.le W ω]
  have hu := lexMinimizer_mem_gridCube b (X.isValidChain ω hs.le) N hW 0 i.castSucc
  have hv := lexMinimizer_mem_gridCube b (X.isValidChain ω hs.le) N hW 0 i.succ
  rw [Fin.val_castSucc] at hu
  rw [Fin.val_succ] at hv
  exact le_grid_pressure hs.le hW.le Q R (hc i) ω (he i) hu hv

end FPP3
