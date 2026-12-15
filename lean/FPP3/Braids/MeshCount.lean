module

public import FPP3.Braids.WindowMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting pairs of net points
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

theorem mesh_pair_count (R : ℕ) (hk : 1 ≤ k) :
    (Fintype.card (WindowMesh R k × WindowMesh R k) : ℝ) ≤ (4*(R:ℝ)+1)^4 * (k:ℝ)^8 := by
  rw [Fintype.card_prod,grid_card]
  push_cast
  have hh : (1:ℝ) ≤ k := by exact_mod_cast hk
  have hh' : (1:ℝ) ≤ (k:ℝ)^2 := one_le_pow₀ hh
  have hs : 2*(2*(R:ℝ)*(k:ℝ)^2)+1 ≤ (4*(R:ℝ)+1)*(k:ℝ)^2 := by linarith only [hh']
  refine le_trans (b := (2*(2*(R:ℝ)*(k:ℝ)^2)+1)^4) (by exact le_of_eq (by ring)) ?_
  refine (pow_le_pow_left₀ (by positivity) hs 4).trans_eq ?_
  ring

theorem finite_failure_union [IsFiniteMeasure P] {ι : Type*} [Fintype ι]
    {E : Set Ω} {A : ι → Set Ω} (h : E ⊆ ⋃ i, A i)
    (hA : ∀ i, P.real (A i) ≤ a) : P.real E ≤ (Fintype.card ι : ℝ) * a := by
  refine (measureReal_mono h).trans ((measureReal_iUnion_fintype_le A).trans ?_)
  simpa only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ] using
    Finset.sum_le_sum (s := Finset.univ) fun i _ => hA i

end FPP3
