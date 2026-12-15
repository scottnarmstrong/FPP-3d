module

public import FPP3.Braids.GridPlacement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rescaling one grid interval and then both transverse coordinates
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

theorem grid_interval (hW : 0 < W) (r a b x : ℝ) :
    r*W*b ≤ r*W*(a+1/2)+W*x ∧ r*W*(a+1/2)+W*x ≤ r*W*(b+1) ↔
      |x-r*(b-a)| ≤ r/2 := by
  rw [abs_le]
  constructor
  · rintro ⟨h₁,h₂⟩
    constructor <;> apply le_of_mul_le_mul_left _ hW <;> linarith only [h₁,h₂]
  rintro ⟨h₁,h₂⟩
  have hh := mul_le_mul_of_nonneg_left h₁ hW.le
  have hh' := mul_le_mul_of_nonneg_left h₂ hW.le
  constructor <;> linarith only [hh,hh']

theorem gridPlacement_iff (hW : 0 < W) (r : ℝ) (k k' : BraidLabel)
    (he : (a₁:ℝ) * ((u-t)*D) - t*D + a*D = (a₂:ℝ) * ((u-t)*D)) (x : BraidSpace) :
    gridPlacement D W t u r a₁ k (braidPoint D W a x) ∈
      gridCube ((u-t)*D) (r*W) 0 a₂ k' ↔ x ∈ labelCube r (k'-k) := by
  simp only [gridCube,mem_ofPred_eq,sub_zero,gridPlacement_lon,braidPoint_lon,he,true_and,
    gridPlacement_tr,grid_interval hW,labelCube,Pi.sub_apply,Int.cast_sub]

end FPP3
