module

public import FPP3.Braids.PreparedRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous marks with uniform probability and negligible exceptional set
-/

public section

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


theorem mark_failure_power :
    ∀ᶠ n in atTop, (dyadicSize n)^(17:ℝ)+(dyadicSize n)^(17:ℝ) ≤ (dyadicSize n)^16 := by
  filter_upwards [dyadic_gap_power (by norm_num : (16:ℝ) < 17)
    (by norm_num : (0:ℝ) ≤ 2)] with n hn
  rw [← two_mul,← Real.rpow_natCast]
  exact_mod_cast hn

theorem ProfilePowers.prepare (h : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀) (hδ : 0 < δ) (hδ' : 0 < δ₀) :
    ∃ L : ℝ, 0 ≤ L ∧ ∀ (a b : ℝ), 0 < a → b < 1 →
      ∀ ε ζ θ c K M : ℝ, MarkLaw L ε ζ θ K M c →
      ∀ᶠ n in atTop, SelectedRecords ν (1/5) a b n δ₀ →
        ∃ (S : Finset ℕ) (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ),
          RecordedRows ν S r₀ ∧
          PreparedRows ν n (meshSteepness α (dyadicSize n)) (meshEntrance ν (1/5) γ n)
            (meshPrice ν (1/5) (2*γ+1) n) e₀ s₀ t₀ a b δ δ₀ ε ζ θ c L K M S r₀ H₀ := by
  obtain ⟨L,hL,hf⟩ := ready_rows hν hδ hδ' (by norm_num : (0:ℝ) ≤ 17)
  refine ⟨L,hL,?_⟩
  intro a b ha hb ε ζ θ c K M hl
  have ha' : 0 ≤ α := by linarith only [hα]
  have hρ : (1:ℝ)/5 ≤ 1/3 := by norm_num
  have hg := mark_room hν ha hb ha' hγ (by positivity : 0 ≤ 2*γ+1)
    (show a/2 < a by linarith only [ha])
  have hu := h.localized hν hρ hα hγ he hs ht (half_pos ha) 17 (by norm_num)
  filter_upwards [hf,hg,hu,mark_failure_power] with n hn hg' hu' hf'
  intro hn'
  obtain ⟨S,r₀,H₀,hw,hS,hr,hh⟩ := hl.select hν hn'
  have hℓ := meshSteepness_one ha' (dyadicSize_pos n) (dyadicSize_le n)
  refine ⟨S,r₀,H₀,hw,hl,hL,hℓ,(meshEntrance_pos hν hρ _ _).le,(meshPrice_pos hν hρ _ _).le,
    hS,hr,hh,?_⟩
  intro p hp hp' P₁ P₂ h₁ h₂
  exact (active_rows_failure hν hL hℓ hl hr (hg' S r₀ hh) (hu' p hp hp' P₁ P₂ h₁ h₂)
    (hn S hS r₀ H₀ ε ζ c K M hl.2.2.1 hr)).trans hf'

end FPP3
