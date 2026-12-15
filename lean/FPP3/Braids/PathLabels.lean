module

public import FPP3.Braids.ListTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Encoding rational paths by relative cube labels
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {k₀ k₁ k₂ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ}

def nodeLabel (k₀ : BraidLabel) (ℓ : Fin N → BraidLabel) (j : ℕ) : BraidLabel :=
  k₀ + pathPt 0 ℓ j

theorem nodeLabel_zero (k₀ : BraidLabel) (ℓ : Fin N → BraidLabel) :
    nodeLabel k₀ ℓ 0 = k₀ := by simp [nodeLabel,pathPt]

theorem nodeLabel_next (k₀ : BraidLabel) (ℓ : Fin N → BraidLabel) (j : Fin N) :
    nodeLabel k₀ ℓ (j.val+1) = k₀ + ℓ j := by simp [nodeLabel,pathPt,j.isLt]

theorem nodeLabel_increment (k₀ : BraidLabel) (ℓ : Fin N → BraidLabel) (j : Fin N) :
    nodeLabel k₀ ℓ (j.val+1) - nodeLabel k₀ ℓ j.val = increments ℓ j := by
  rw [nodeLabel_next,nodeLabel,add_sub_add_left_eq_sub]
  rfl

def PathLabels (τ : ℕ → ℚ) (w : RationalTrajectory)
    (k₀ : BraidLabel) (ℓ : Fin N → BraidLabel) : Prop :=
  ∀ j ≤ N, w (τ j) ∈ labelCube 1 (nodeLabel k₀ ℓ j)

theorem path_labels (h : w (τ 0) ∈ labelCube 1 k₀) (N : ℕ) :
    ∃ ℓ : Fin N → BraidLabel, PathLabels τ w k₀ ℓ := by
  choose L hL using fun j : ℕ => labelCube_cover zero_lt_one (w (τ j))
  let ℓ (i : Fin N) := L (i.val+1) - k₀
  refine ⟨ℓ,?_⟩
  intro j hj
  cases j with
  | zero => rwa [nodeLabel_zero]
  | succ j =>
    have he := nodeLabel_next k₀ ℓ (⟨j,hj⟩ : Fin N)
    change nodeLabel k₀ ℓ (j+1) = k₀+(L (j+1)-k₀) at he
    rw [he,add_sub_cancel]
    exact hL _

theorem labelCube_sub (h : y ∈ labelCube 1 k₂) (k₁ : BraidLabel) :
    y - labelPosition 1 k₁ ∈ labelCube 1 (k₂-k₁) := by
  intro i
  rw [PiLp.sub_apply,labelPosition_apply,Pi.sub_apply,Int.cast_sub,
    mul_sub,sub_sub_sub_cancel_right]
  exact h i

theorem cube_kinetic_lower (hx : x ∈ labelCube 1 k₁) (hy : y ∈ labelCube 1 k₂)
    (hs : 0 < s) (hs' : s ≤ 4) :
    zNorm (k₂-k₁)^2 / 16 - 1/2 ≤ kinetic s x y := by
  have he := labelCube_sub hx k₁
  rw [sub_self] at he
  have hh := jumpCells_square zero_le_one
    (show (x-labelPosition 1 k₁,y-labelPosition 1 k₁) ∈ jumpCells 1 (k₂-k₁) from
      ⟨he,labelCube_sub hy k₁⟩)
  rw [dist_sub_right] at hh
  refine le_trans (b := dist x y^2 / 8) (by linarith only [hh]) ?_
  exact div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) (by linarith)

theorem PathLabels.kinetic (h : PathLabels τ w k₀ ℓ) (j : Fin N) (hs : 0 < s) (hs' : s ≤ 4) :
    zNorm (increments ℓ j)^2 / 16 - 1/2 ≤ FPP3.kinetic s (w (τ j.val)) (w (τ (j.val+1))) := by
  rw [← nodeLabel_increment k₀]
  exact cube_kinetic_lower (h _ j.isLt.le) (h _ j.isLt) hs hs'

end FPP3
