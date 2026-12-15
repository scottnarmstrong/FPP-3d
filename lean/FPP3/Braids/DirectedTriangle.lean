module

public import FPP3.Braids.DirectedSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rescaling preserves triangle defects and exact minimizers
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {ρ : Pt 2 → ℝ}

theorem directed_defect (ρ : Pt 2 → ℝ) (L Q W t s u : ℝ) (x y z : BraidSpace) :
    directedCost ρ L Q W t s x z + directedCost ρ L Q W s u z y - directedCost ρ L Q W t u x y =
      (passageTime ρ (braidPoint L W t x) (braidPoint L W s z) +
       passageTime ρ (braidPoint L W s z) (braidPoint L W u y) -
       passageTime ρ (braidPoint L W t x) (braidPoint L W u y)) / Q := by
  unfold directedCost
  ring

theorem directed_triangle (hρ : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (hQ : 0 < Q) (L W t s u : ℝ) (x y z : BraidSpace) :
    directedCost ρ L Q W t u x y ≤ directedCost ρ L Q W t s x z + directedCost ρ L Q W s u z y := by
  apply sub_nonneg.mp
  rw [directed_defect]
  exact div_nonneg (sub_nonneg.mpr (passageTime_triangle hρ hb _ _ _)) hQ.le

theorem directed_exact_iff (hQ : 0 < Q) :
    directedCost ρ L Q W t u x y = directedCost ρ L Q W t s x z + directedCost ρ L Q W s u z y ↔
      passageTime ρ (braidPoint L W t x) (braidPoint L W u y) =
      passageTime ρ (braidPoint L W t x) (braidPoint L W s z) +
      passageTime ρ (braidPoint L W s z) (braidPoint L W u y) := by
  rw [eq_comm,← sub_eq_zero,directed_defect,div_eq_zero_iff,or_iff_left hQ.ne',
    sub_eq_zero,eq_comm]

theorem directed_exact (hρ : Measurable ρ) (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hL : 0 < L) (hW : 0 < W) (hs : s ∈ Icc t u) (x y : BraidSpace)
    (hQ : 0 < Q) :
    ∃ z, directedCost ρ L Q W t u x y = directedCost ρ L Q W t s x z + directedCost ρ L Q W s u z y := by
  obtain ⟨z,hz⟩ := directed_plane_split hρ ha hb hL hW hs x y
  exact ⟨z,(directed_exact_iff hQ).mpr hz⟩

end FPP3
