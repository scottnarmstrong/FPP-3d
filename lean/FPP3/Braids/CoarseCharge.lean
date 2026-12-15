module

public import FPP3.Braids.UnstableChain
public import FPP3.Braids.ChainDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the unstable mass at separated levels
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
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}


noncomputable def chainFactor (C A B : ℝ) := 4*(1+2*507*C*A*B)

def CoarseCharge (ν : ProbabilityMeasure RationalField) (n P : ℕ) (α C A B η : ℝ) :=
  0 < n ∧ 2*(P:ℝ) ≤ α*n ∧
  (P:ℝ) * Real.exp (1-(n:ℝ)/P) ≤ (dyadicSize n)^((1:ℝ)/(2*P)) ∧
  ∀ (T : Finset ℕ), (∀ j ∈ T, j ≤ n) →
    ∀ D : ℝ, 0 ≤ D → D ≤ 4*(dyadicSize n)^16 →
      (Fintype.card (MeshSite ν (1/5) n):ℝ)*D +
        (T.card:ℝ)*(fineBill C η n*A*B*(dyadicSize n)^((1:ℝ)/(2*P))) ≤
      chainFactor C A B * (n:ℝ) * (dyadicSize n)^((1:ℝ)/(2*P)-((51:ℝ)/20)*η)

theorem chainFactor_pos (hC : 1 ≤ C) (hA : 0 ≤ D₁) (hB : 0 ≤ D₂) :
    0 < chainFactor C D₁ D₂ := by
  have hh := zero_lt_one.trans_le hC
  unfold chainFactor
  positivity

theorem coarse_charge (hν : MomentLimit ν) (hC : 1 ≤ C)
    (hP : 0 < Pₐ) (hα : 0 < α) (hA : 0 ≤ D₁) (hB : 0 ≤ D₂) (hη : 0 ≤ η) :
    ∀ᶠ n in atTop, CoarseCharge ν n Pₐ α C D₁ D₂ η := by
  have hp : (1:ℝ) ≤ Pₐ := by exact_mod_cast hP
  have hg : (1:ℝ)/(2*Pₐ) ≤ 10 := by
    rw [div_le_iff₀ (by linarith only [hp] : (0:ℝ) < 2*Pₐ)]
    linarith only [hp]
  filter_upwards [failure_power hν hC hA hB hη hg,chain_mesh_size hα Pₐ,chain_decay hP]
    with n hn hm hd
  refine ⟨hm.1,hm.2,hd,?_⟩
  intro T ht D hD hD'
  have hh := hn T ht (D/4) (by positivity) (by linarith only [hD'])
  have hf := fineBill_nonneg hC η n
  have hu := dyadicSize_pos n
  have he : 0 ≤ (T.card:ℝ)*(fineBill C η n*D₁*D₂*(dyadicSize n)^((1:ℝ)/(2*Pₐ))) :=
    by positivity
  unfold chainFactor
  linarith only [hh,he]

end FPP3
