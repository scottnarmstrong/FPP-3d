module

public import FPP3.Braids.CoarseCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform containment of all selected fine cylinders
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


def TerminalSpacing (ν : ProbabilityMeasure RationalField) (n : ℕ) (η b M : ℝ) :=
  ∀ {S r₀ H₀ K₁ M₀}, MarkRows ν S r₀ H₀ K₁ M₀ →
    (∀ i ∈ S, (dyadicSize n)^b ≤ (r₀ i:ℝ)) →
    ∀ {r : ℚ} {H : ℝ}, 0 < r → (r:ℝ) ≤ (dyadicSize n)^(1-η) → 0 ≤ H → H ≤ M →
      FineNested ν n S r₀ H₀ r H

theorem terminal_spacing (hν : MomentLimit ν) (hM : 1 ≤ M) (hb : b₀ < 1-η) :
    ∀ᶠ n in atTop, TerminalSpacing ν n η b₀ M := by
  obtain ⟨δ,hδ,hh⟩ := fine_nested hν hM
  filter_upwards [dyadic_gap_power hb (inv_pos.mpr hδ).le] with n hn
  intro S r₀ H₀ K₁ M₀ hm hS r H hr hu hH he
  refine hh hm hr hH he ?_ n
  intro i hi
  rw [← inv_mul_le_iff₀ hδ]
  exact ((mul_le_mul_of_nonneg_left hu (inv_pos.mpr hδ).le).trans hn).trans (hS i hi)

theorem TerminalSpacing.rows (hf : TerminalSpacing ν n η b₀ M₃)
    (hν : MomentLimit ν)
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (h' : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₁' δ₃ δ₄ ε ζ θ c₁ L₁ M₀ M₃ S₁ r₁ H₁)
    (hb : b₁' ≤ 1) :
    ∀ j ∈ S₁, FineNested ν n S r₀ H₀ (r₁ j) (H₁ j) := by
  intro j hj
  obtain ⟨hr,_,_,hh,_⟩ := h'.markRows hν j hj
  refine hf (h.markRows hν) ?_ hr (h'.scales hb hj).2.1
    (by linarith only [hh.1]) hh.2
  exact fun i hi => (h.2.2.2.2.2.2.2.1 i hi).1

end FPP3
