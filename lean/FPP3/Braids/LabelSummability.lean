module

public import FPP3.Braids.GaussianJumpTail
public import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summability of Gaussian majorants on the label lattice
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
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

theorem label_gaussian_summable (hc : 0 < c) :
    Summable (fun k : BraidLabel => exp (-c * zNorm k ^ 2)) := by
  classical
  refine summable_of_sum_le (c := gaussSum1 c ^ 2) (fun _ => (exp_pos _).le) ?_
  intro S
  let T := S.biUnion fun k => Finset.univ.image k
  let B := Fintype.piFinset (fun _ : Fin 2 => T)
  have hsub : S ⊆ B := by
    intro k hk
    rw [Fintype.mem_piFinset]
    exact fun i => Finset.mem_biUnion.mpr
      ⟨k,hk,Finset.mem_image_of_mem _ (Finset.mem_univ i)⟩
  refine (Finset.sum_le_sum_of_subset_of_nonneg hsub
    (fun _ _ _ => (exp_pos _).le)).trans ?_
  refine le_trans (le_of_eq ?_) (sum_piFinset_exp_le (m := 2) hc T)
  refine Finset.sum_congr rfl (fun k _ => ?_)
  rw [zNorm,Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)]

theorem label_gaussian_domination (hc : 0 < c) {Y : BraidLabel → ℝ}
    (hY : ∀ k, 0 ≤ Y k) (h : ∀ k, Y k ≤ K * exp (-c * zNorm k ^ 2)) :
    Summable Y :=
  Summable.of_nonneg_of_le hY h ((label_gaussian_summable hc).mul_left K)

end FPP3
