module

public import FPP3.Braids.LabelCube
public import IsotropicVariance.Paper.Proofs.Profiles.GridGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compactness and quadratic separation of the jump cells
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

theorem labelPosition_zero (r : ℝ) : labelPosition r 0 = 0 := by
  apply PiLp.ext
  intro i
  simp [labelPosition_apply]

theorem labelPosition_norm (hr : 0 ≤ r) (k : BraidLabel) :
    ‖labelPosition r k‖ = r*zNorm k := by
  refine (sq_eq_sq₀ (norm_nonneg _) (mul_nonneg hr (zNorm_nonneg _))).mp ?_
  rw [EuclideanSpace.real_norm_sq_eq,mul_pow,zNorm,Real.sq_sqrt (Finset.sum_nonneg
    (fun _ _ => sq_nonneg _)),Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => mul_pow _ _ _

theorem labelCube_compact (hr : 0 ≤ r) (k : BraidLabel) : IsCompact (labelCube r k) :=
  (isCompact_closedBall (labelPosition r k) r).of_isClosed_subset
    (labelCube_closed r k) (fun _ hx => labelCube_radius hr hx)

theorem jumpCells_compact (hr : 0 ≤ r) (k : BraidLabel) : IsCompact (jumpCells r k) :=
  (labelCube_compact hr 0).prod (labelCube_compact hr k)

theorem jumpCells_nonempty (hr : 0 ≤ r) (k : BraidLabel) : (jumpCells r k).Nonempty :=
  ⟨(labelPosition r 0,labelPosition r k),labelCube_center hr 0,labelCube_center hr k⟩

theorem jumpCells_square (hr : 0 ≤ r) (h : (x,y) ∈ jumpCells r k) :
    r^2 * (zNorm k ^ 2 / 2 - 4) ≤ dist x y ^ 2 := by
  have hx := labelCube_radius hr h.1
  have hy := labelCube_radius hr h.2
  rw [labelPosition_zero,dist_comm] at hx
  have he := dist_triangle4 0 x y (labelPosition r k)
  rw [dist_zero_left,labelPosition_norm hr] at he
  have hh := pow_le_pow_left₀ (mul_nonneg hr (zNorm_nonneg k))
    (show r * zNorm k ≤ dist x y + 2*r by linarith only [hx,hy,he]) 2
  linarith only [hh,sq_nonneg (dist x y - 2*r)]

end FPP3
