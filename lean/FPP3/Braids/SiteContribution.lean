module

public import FPP3.Braids.LagDecomposition
public import FPP3.Braids.SiteLabels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Assigning the two one-sided responses to spatial sites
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


noncomputable def assigned (r : ℝ) (x : BraidSpace) (k : BraidLabel) (V : ℝ) : ℝ :=
  if siteLabel r x = k then V else 0

theorem assigned_abs (hv : |v| ≤ C) (r : ℝ) (x : BraidSpace) (k : BraidLabel) :
    |assigned r x k v| ≤ assigned r x k C ∧ assigned r x k C ≤ C := by
  by_cases hh : siteLabel r x = k
  · simp [assigned,hh,hv]
  · simp [assigned,hh,(abs_nonneg _).trans hv]

theorem assigned_sum (hr : 0 < r) (hr' : r ≤ R) (hx : ‖x‖ ≤ R) (V : ℝ) :
    ∑ k ∈ siteLabels r R, assigned r x k V = V := by
  simp [assigned,siteLabel_inside hr hr' hx]

noncomputable def siteIntegral (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B r : ℝ)
    (w w' : RationalTrajectory) (X : RationalField) (k : BraidLabel) : ℝ :=
  assigned r (w (hatTime N (j-1))) k (centeredIntegral N j ℓ p q e₀ R d₀ B w X)
  - assigned r (w' (hatTime N (j-1))) k (centeredIntegral N j ℓ q p e₀ R d₀ B w' X)

noncomputable def siteMass (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B r : ℝ)
    (w w' : RationalTrajectory) (X : RationalField) (k : BraidLabel) : ℝ :=
  assigned r (w (hatTime N (j-1))) k (centeredMass N j ℓ p q e₀ R d₀ B w X)
  + assigned r (w' (hatTime N (j-1))) k (centeredMass N j ℓ q p e₀ R d₀ B w' X)

theorem siteIntegral_bound (hd : 0 ≤ d₀) (hB : 0 ≤ B)
    (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R r : ℝ) (w w' : RationalTrajectory)
    (X : RationalField) (k : BraidLabel) :
    |siteIntegral N j ℓ p q e₀ R d₀ B r w w' X k| ≤ siteMass N j ℓ p q e₀ R d₀ B r w w' X k ∧
    siteMass N j ℓ p q e₀ R d₀ B r w w' X k ≤ 6*(N:ℝ)*d₀*B := by
  have hh (p q : BraidSpace) (u : RationalTrajectory) :=
    centeredIntegral_bound hd hB N j ℓ p q e₀ R u X
  have hl := assigned_abs (hh p q w).1 r (w (hatTime N (j-1))) k
  have hr := assigned_abs (hh q p w').1 r (w' (hatTime N (j-1))) k
  exact ⟨(abs_sub _ _).trans (add_le_add hl.1 hr.1),
    (add_le_add (hl.2.trans (hh p q w).2) (hr.2.trans (hh q p w').2)).trans_eq (by ring)⟩

end FPP3
