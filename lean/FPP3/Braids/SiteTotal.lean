module

public import FPP3.Braids.MeasuredSite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A total mass estimate independent of the number of labels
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


theorem assigned_sum_le {A : Finset BraidLabel} (hv : 0 ≤ v) (r : ℝ) (x : BraidSpace) :
    ∑ k ∈ A, assigned r x k v ≤ v := by
  by_cases hh : siteLabel r x ∈ A
  · simp [assigned,hh]
  simp [assigned,hh,hv]

theorem siteMass_sum_le (A : Finset BraidLabel) (hd : 0 ≤ d₀) (hB : 0 ≤ B)
    (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R r : ℝ) (w w' : RationalTrajectory)
    (X : RationalField) :
    ∑ k ∈ A, siteMass N j ℓ p q e₀ R d₀ B r w w' X k ≤ 6*(N:ℝ)*d₀*B := by
  have hh (p q : BraidSpace) (u : RationalTrajectory) :=
    centeredIntegral_bound hd hB N j ℓ p q e₀ R u X
  have hs (p q : BraidSpace) (u : RationalTrajectory) :=
    (assigned_sum_le (A:=A) ((abs_nonneg _).trans (hh p q u).1)
      r (u (hatTime N (j-1)))).trans (hh p q u).2
  unfold siteMass
  rw [Finset.sum_add_distrib]
  exact (add_le_add (hs p q w) (hs q p w')).trans_eq (by ring)

theorem siteIntegral_sum_abs (A : Finset BraidLabel) (hd : 0 ≤ d₀) (hB : 0 ≤ B)
    (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R r : ℝ) (w w' : RationalTrajectory)
    (X : RationalField) :
    |∑ k ∈ A, siteIntegral N j ℓ p q e₀ R d₀ B r w w' X k| ≤ 6*(N:ℝ)*d₀*B :=
  (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum (fun k _ =>
    (siteIntegral_bound hd hB N j ℓ p q e₀ R r w w' X k).1)).trans
      (siteMass_sum_le A hd hB N j ℓ p q e₀ R r w w' X))

end FPP3
