module

public import FPP3.Braids.MeshCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exponential tail dominates the count of cell pairs
-/

public section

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
variable {C : ℝ}
variable {R k : ℕ}

theorem mesh_exponential_zero (hC : 0 < C) (hε : 0 < ε) :
    Tendsto (fun k : ℕ => (k:ℝ)^8 * exp (-(ε/C)*(k:ℝ))) atTop (𝓝 0) := by
  have hr : exp (-(ε/C)) < 1 := exp_lt_one_iff.mpr (neg_neg_of_pos (div_pos hε hC))
  refine (tendsto_pow_const_mul_const_pow_of_lt_one 8 (exp_pos _).le hr).congr ?_
  intro k
  rw [mul_comm (-(ε/C)),exp_nat_mul]

theorem mesh_tail (R : ℕ) (hC : 0 < C) (hε : 0 < ε) (hδ : 0 < δ) :
    ∀ᶠ k in atTop, (Fintype.card (WindowMesh R k × WindowMesh R k) : ℝ) * (2*exp (-(ε/C)*(k:ℝ))) ≤ δ := by
  have hh := (mesh_exponential_zero hC hε).const_mul ((4*(R:ℝ)+1)^4*2)
  rw [mul_zero] at hh
  filter_upwards [hh.eventually (ge_mem_nhds hδ),eventually_ge_atTop 1] with k hk hk'
  refine (mul_le_mul_of_nonneg_right (mesh_pair_count R hk') (by positivity)).trans ?_
  linarith only [hk]

end FPP3
