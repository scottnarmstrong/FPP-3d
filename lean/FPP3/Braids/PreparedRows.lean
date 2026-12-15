module

public import FPP3.Braids.ActiveRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All ingredients for a deterministic list of selected radii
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


def PreparedRows (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (ℓ d B : ℝ) (e : BraidSpace) (s t a b δ δ₀ ε ζ θ c L K M : ℝ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) :=
  MarkLaw L ε ζ θ K M c ∧ 0 ≤ L ∧ 1 ≤ ℓ ∧ 0 ≤ d ∧ 0 ≤ B ∧
  δ₀*n ≤ (S.card:ℝ) ∧ LoweringRows ν S r₀ H₀ ε ζ c K M ∧
  (∀ j ∈ S, (r₀ j:ℝ) ∈ Icc ((dyadicSize n)^b) ((dyadicSize n)^a)) ∧
  ∀ p : BraidSpace, s ≤ ‖p‖ → ‖p‖ ≤ t → ∀ P₁ P₂,
    Optimum ν ℓ 0 P₁ → Optimum ν ℓ p P₂ →
    (ν : Measure RationalField).real
      {X | ¬ActiveRows ν n S r₀ H₀ ε ζ θ c L M ℓ δ p e d B P₁ P₂ X} ≤ (dyadicSize n)^16

theorem PreparedRows.markRows
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (hν : MomentLimit ν) :
    MarkRows ν S r₀ H₀ (closeSlack ν θ r₀ H₀) M := by
  obtain ⟨hl,_,_,_,_,_,hs,_⟩ := h
  exact hs.markRows hν (hl.2.2.2.1 K le_rfl).2.1.le

theorem PreparedRows.scales
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (hb : b₀ ≤ 1) (hk : k ∈ S) :
    dyadicSize n ≤ (r₀ k:ℝ) ∧ (r₀ k:ℝ) ≤ (dyadicSize n)^a₀ ∧ k ≤ n := by
  obtain ⟨_,_,_,_,_,_,hs,hh,_⟩ := h
  obtain ⟨h₁,h₂⟩ := hh k hk
  have he : dyadicSize n ≤ (r₀ k:ℝ) := (Real.rpow_one _).symm.le.trans
    ((Real.rpow_le_rpow_of_exponent_ge (dyadicSize_pos n) (dyadicSize_le n) hb).trans h₁)
  refine ⟨he,h₂,?_⟩
  obtain ⟨_,hf,_,_⟩ := hs k hk
  by_contra! h'
  have hu := dyadicSize_antitone (Nat.succ_le_of_lt h')
  rw [dyadicSize_half] at hu
  linarith only [hu,hf.2,he,dyadicSize_pos n]

theorem PreparedRows.active
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (hs : s₀ ≤ ‖p₀‖) (ht : ‖p₀‖ ≤ t₀) (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂) :
    (ν : Measure RationalField).real
      {X | ¬ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X} ≤ (dyadicSize n)^16 :=
  h.2.2.2.2.2.2.2.2 p₀ hs ht P₁ P₂ h₁ h₂

end FPP3
