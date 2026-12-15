module

public import FPP3.Braids.ScaledSlab
public import IsotropicVariance.Paper.Proofs.SlabComparison.Chain
public import IsotropicVariance.Paper.Contracts.Slab
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Admissible face pairs in scaled slabs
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
variable {D : ℝ} {I : Type} {α β : I → ℝ}
open IsotropicVariance.Infra.Slab
open IsotropicVariance.Paper.Proofs.SlabComparison

theorem scaledSlab_endpoints (hD : 0 ≤ D) (htu : t ≤ u)
    (W : ℝ) (x y : BraidSpace) :
    braidPoint D W t x ∈ (scaledSlab D t u).set ∧
    braidPoint D W u y ∈ (scaledSlab D t u).set := by
  rw [mem_scaledSlab,mem_scaledSlab,braidPoint_lon,braidPoint_lon]
  have hh := mul_le_mul_of_nonneg_right htu hD
  exact ⟨⟨le_rfl,hh⟩,hh,le_rfl⟩

theorem scaledSlab_admissible (hD : 0 ≤ D) (hW : 0 ≤ W) (htu : t ≤ u)
    (hd : W * dist x y ≤ (u-t)*D) :
    Contracts.IsSlabPair (scaledSlab D t u) (braidPoint D W t x)
      (braidPoint D W t x) (braidPoint D W u y) := by
  have hp := mul_nonneg (sub_nonneg.mpr htu) hD
  refine ⟨Or.inl ⟨mem_e1Slab_face₀ _ _ _ (braidPoint_lon _ _ _ _),
    mem_e1Slab_face₁ _ _ _ ?_⟩,?_,?_⟩
  · rw [braidPoint_lon]
    ring
  · rw [sub_self,norm_zero,scaledSlab_width]
    exact hp
  rw [← dist_eq_norm,dist_comm,scaledSlab_width]
  refine (braidPoint_dist_upper hD hW htu x y).trans ?_
  have h₂ := Real.le_sqrt_of_sq_le (by norm_num : (2:ℝ)^2 ≤ 5)
  linarith only [hd,mul_le_mul_of_nonneg_right h₂ hp]

end FPP3
