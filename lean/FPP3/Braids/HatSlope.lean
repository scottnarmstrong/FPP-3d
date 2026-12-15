module

public import FPP3.Braids.HatTime
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Telescope the derivatives of all piecewise affine hat shifts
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}


noncomputable def hatFlux (N j : ℕ) (e₀ : BraidSpace) (w : RationalTrajectory) :=
  (N:ℝ) * ⟪w (hatTime N j) - w (hatTime N (j-1)),e₀⟫

noncomputable def hatDot (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) (w : RationalTrajectory) :=
  (if j = 0 then ⟪initialGradient ℓ p w,e₀⟫ else 0) +
    (hatFlux N j e₀ w - hatFlux N (j+1) e₀ w)

theorem hatFlux_continuous (N j : ℕ) (e₀ : BraidSpace) : Continuous (hatFlux N j e₀) :=
  continuous_const.mul (((continuous_apply (A := fun _ : ℚ => BraidSpace) (hatTime N j)).sub
    (continuous_apply (hatTime N (j-1)))).inner continuous_const)

theorem hatDot_continuous (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) :
    Continuous (hatDot N j ℓ p e₀) := by
  refine Continuous.add ?_ ((hatFlux_continuous N j e₀).sub (hatFlux_continuous N (j+1) e₀))
  by_cases hj : j = 0
  · simp only [ite_eq_left hj]
    exact (initialGradient_continuous ℓ p).inner continuous_const
  simp only [ite_eq_right hj]
  exact continuous_const

theorem hatDot_cut (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) (w : RationalTrajectory) :
    hatDot N j ℓ p e₀ w = (if j = 0 then ⟪initialGradient ℓ p w,e₀⟫ else 0) +
      actionCutSlope (hatTime N (j-1)) (hatTime N j) (hatTime N (j+1))
        ((N:ℝ) • e₀) (-((N:ℝ) • e₀)) w := by
  simp only [hatDot,hatFlux,actionCutSlope,Nat.add_sub_cancel,inner_neg_right,
    real_inner_smul_right,sub_eq_add_neg]

theorem hatFlux_zero (N : ℕ) (e₀ : BraidSpace) (w : RationalTrajectory) :
    hatFlux N 0 e₀ w = 0 := by
  simp [hatFlux]

theorem hatFlux_end (hN : 0 < N) (e₀ : BraidSpace) (w : RationalTrajectory) :
    hatFlux N (N+1) e₀ w = 0 := by
  rw [hatFlux,Nat.add_sub_cancel,hatTime_end hN (Nat.le_succ N),hatTime_end hN le_rfl]
  simp

theorem sum_hatDot (hN : 0 < N) (ℓ : ℝ) (p e₀ : BraidSpace) (w : RationalTrajectory) :
    ∑ j ∈ Finset.range (N+1), hatDot N j ℓ p e₀ w = ⟪initialGradient ℓ p w,e₀⟫ := by
  have hh := Finset.sum_range_sub (fun j => hatFlux N j e₀ w) (N+1)
  rw [hatFlux_end hN,hatFlux_zero,sub_zero] at hh
  unfold hatDot
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib]
  rw [Finset.sum_sub_distrib,sub_eq_zero] at hh
  rw [hh,sub_self,add_zero]
  simp

end FPP3
