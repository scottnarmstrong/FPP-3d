module

public import FPP3.Braids.PreparedMass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mesh power in the fine mark estimate
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}


noncomputable def fineFactor (C L M c : ℝ) :=
  4*(1+2*507*C*(markingCost (markingRadius L M)/c))

def FineCharge (ν : ProbabilityMeasure RationalField) (n : ℕ) (C L M c η γ : ℝ) :=
  ∀ (T : Finset ℕ), (∀ j ∈ T, j ≤ n) →
    ∀ D J : ℝ, 0 ≤ D → D ≤ 4*(dyadicSize n)^16 → J ≤ (dyadicSize n)^γ →
      (Fintype.card (MeshSite ν (1/5) n):ℝ)*D +
        (T.card:ℝ)*(fineBill C η n*(markingCost (markingRadius L M)/c * J)) ≤
      fineFactor C L M c * (n:ℝ) * (dyadicSize n)^(γ-((51:ℝ)/20)*η)

theorem fineFactor_pos (hC : 1 ≤ C) (hc : 0 < c) (L M : ℝ) : 0 < fineFactor C L M c := by
  have hh := markingCost_pos (markingRadius L M)
  have he := zero_lt_one.trans_le hC
  unfold fineFactor
  positivity

theorem fine_charge (hν : MomentLimit ν) (hC : 1 ≤ C)
    (hc : 0 < c) (hη : 0 ≤ η) (hγ : γ ≤ 10) (L M : ℝ) :
    ∀ᶠ n in atTop, FineCharge ν n C L M c η γ := by
  let A := markingCost (markingRadius L M)/c
  have ha : 0 ≤ A := (div_pos (markingCost_pos _) hc).le
  filter_upwards [failure_power hν hC ha zero_le_one hη hγ] with n hn
  intro T ht D J hD hD' hJ
  have hh := hn T ht (D/4) (by positivity) (by linarith only [hD'])
  have hf := fineBill_nonneg hC η n
  have hp := Real.rpow_pos_of_pos (dyadicSize_pos n) γ
  have hu : J ≤ 4*(dyadicSize n)^γ := by linarith only [hp,hJ]
  have he := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hu ha) hf) (Nat.cast_nonneg T.card)
  change _ ≤ 4*(1+2*507*C*A)*(n:ℝ)*(dyadicSize n)^(γ-((51:ℝ)/20)*η)
  change _ + (T.card:ℝ)*(fineBill C η n*(A*J)) ≤ _
  linarith only [hh,he]

end FPP3
