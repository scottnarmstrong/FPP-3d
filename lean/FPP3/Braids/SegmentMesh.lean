module

public import FPP3.Braids.RecordSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A bounded chain from the origin to any prescribed point
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {F₀ : BraidPair → ℝ} {w : BraidPair} {N n : ℕ}

noncomputable def segmentPoint (w : BraidPair) (N n : ℕ) : BraidPair :=
  ((n:ℝ)/(N:ℝ)) • w

theorem segmentPoint_zero (w : BraidPair) (N : ℕ) : segmentPoint w N 0 = 0 := by
  simp [segmentPoint]

theorem segmentPoint_end (w : BraidPair) (hN : 0 < (N:ℝ)) : segmentPoint w N N = w := by
  simp [segmentPoint,hN.ne']

theorem segmentPoint_norm (hN : 0 < (N:ℝ)) (hn : n ≤ N) (w : BraidPair) :
    ‖segmentPoint w N n‖ ≤ ‖w‖ := by
  rw [segmentPoint,norm_smul,Real.norm_of_nonneg (by positivity)]
  exact mul_le_of_le_one_left (norm_nonneg _) ((div_le_one hN).mpr (by exact_mod_cast hn))

theorem segmentPoint_step (hN : 0 < (N:ℝ)) (hw : ‖w‖ ≤ η*N) (n : ℕ) :
    dist (segmentPoint w N (n+1)) (segmentPoint w N n) ≤ η := by
  rw [dist_eq_norm,segmentPoint,segmentPoint,← sub_smul,Nat.cast_add,Nat.cast_one,← sub_div,
    add_sub_cancel_left,norm_smul,Real.norm_of_nonneg (by positivity),one_div,inv_mul_eq_div]
  exact (div_le_iff₀ hN).mpr hw

theorem segment_count (w : BraidPair) (hη : 0 < η) :
    ∃ N : ℕ, 0 < (N:ℝ) ∧ ‖w‖ ≤ η*N := by
  obtain ⟨N,hN⟩ := exists_nat_gt (‖w‖/η)
  exact ⟨N,(div_nonneg (norm_nonneg _) hη.le).trans_lt hN,(div_le_iff₀' hη).mp hN.le⟩

end FPP3
