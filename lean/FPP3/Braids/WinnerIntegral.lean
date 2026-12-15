module

public import FPP3.Braids.CenteredIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovering one side of the signed comparison
-/

public section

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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem WinnerWindow.integral_eq (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hd : 0 ≤ d₀) (hB : 0 ≤ B) (hp : ‖p‖ ≤ R) (q : BraidSpace) :
    centeredIntegral N j ℓ p q e₀ R d₀ B w X = ∫ c in Icc (-(ℓ*dist p q)) (ℓ*dist p q),
      winnerDefect N j ℓ p q e₀ R d₀ B w X c := by
  refine center_integral_eq _ (hw.centered_eq hℓ hN hj hj' he hd q) ?_
  intro c hc
  obtain ⟨hl,ht,hv,_⟩ := hw.defect_rival hℓ hN hB hp hc
  exact ⟨ht,hl,by linarith only [hv,hB]⟩

theorem WinnerWindow.reflect_eq (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hd : 0 ≤ d₀) (hB : 0 ≤ B) (hp : ‖p‖ ≤ R) (q : BraidSpace) :
    centeredIntegral N j ℓ p q e₀ R d₀ B w X = ∫ c in Icc (-(ℓ*dist q p)) (ℓ*dist q p),
      winnerDefect N j ℓ p q e₀ R d₀ B w X (-c) := by
  let f := winnerDefect N j ℓ p q e₀ R d₀ B w X
  have ht (c : ℝ) (hc : f c ≠ 0) : |c| ≤ ℓ*dist p q :=
    (hw.defect_rival hℓ hN hB hp hc).2.1
  have hu (c : ℝ) (hc : c ∉ Icc (-(ℓ*dist p q)) (ℓ*dist p q)) : f c = 0 := by
    by_contra hn
    exact hc (abs_le.mp (ht _ hn))
  have hv (c : ℝ) (hc : c ∉ Icc (-(ℓ*dist q p)) (ℓ*dist q p)) : f (-c) = 0 := by
    by_contra hn
    have hh := ht _ hn
    rw [abs_neg,dist_comm p q] at hh
    exact hc (abs_le.mp hh)
  rw [hw.integral_eq hℓ hN hj hj' he hd hB hp q]
  exact ((setIntegral_eq_integral_of_forall_compl_eq_zero hu).trans
    (integral_neg_eq_self f volume).symm).trans
      (setIntegral_eq_integral_of_forall_compl_eq_zero (f:=fun c => f (-c)) hv).symm

end FPP3
