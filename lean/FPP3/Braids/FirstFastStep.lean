module

public import FPP3.Braids.SlowWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A first faster step retains control of the preceding window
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
variable {η : ℝ} {i₀ : RationalStep}
variable {I A : ℝ → ℝ} {S T U V L ξ ζ : ℝ}

theorem first_fast_step (ha : 0 < α) (hξ : 0 < ξ) (hδ : 0 < δ) (hg : δ ≤ γ)
    (B L U : ℝ) :
    ∃ V : ℝ, ∀ A : ℝ → ℝ, LogGrowth A α B L →
      ∀ t : ℝ, L+ξ ≤ t → t ≤ U → SlowWindow A ξ γ t →
      ∃ s : ℝ, t ≤ s ∧ s ≤ V ∧ SlowWindow A ξ γ s ∧ δ/2 ≤ A (s+δ)-A s := by
  have hp := half_pos hδ
  obtain ⟨N,hN⟩ := exists_nat_gt ((α*U+2*B-L)/(δ/2))
  refine ⟨U+(N:ℝ)*δ,?_⟩
  intro A h t ht ht' hs
  by_contra hf
  have he (n : ℕ) (hn : n ≤ N) :
      A (t+(n:ℝ)*δ) ≤ A t + (n:ℝ)*(δ/2) ∧ SlowWindow A ξ γ (t+n*δ) := by
    induction n with
    | zero => simpa using hs
    | succ n ih =>
      obtain ⟨hh,hs'⟩ := ih (Nat.le_of_succ_le hn)
      let s := t+(n:ℝ)*δ
      have hu : t ≤ s := le_add_of_nonneg_right (by positivity)
      have hu' : s ≤ U+(N:ℝ)*δ :=
        add_le_add ht' (mul_le_mul_of_nonneg_right
          (by exact_mod_cast Nat.le_of_succ_le hn) hδ.le)
      have hw : A (s+δ)-A s < δ/2 :=
        lt_of_not_ge fun hc => hf ⟨s,hu,hu',hs',hc⟩
      have hs₀ : t+(↑(n+1):ℝ)*δ = s+δ := by unfold s; push_cast; ring
      rw [hs₀]
      refine ⟨?_,slow_window_step h (ht.trans hu) hξ hδ hg hs' hw.le⟩
      push_cast
      change A s ≤ _ at hh
      linarith only [hh,hw]
  have hl : L ≤ t := by linarith
  have hl' : L ≤ t+(N:ℝ)*δ := hl.trans (le_add_of_nonneg_right (by positivity))
  linarith only [hl,(h.2 _ hl').1,(h.2 _ hl).2,(he N le_rfl).1,
    mul_le_mul_of_nonneg_left ht' ha.le,(div_lt_iff₀ hp).mp hN]

theorem log_levels (ha : 0 < α) (hξ : 0 < ξ) (hξ' : ξ ≤ γ) (hg : α*ξ < γ/2)
    (hδ : 0 < δ) (hδ' : δ ≤ γ) (B L : ℝ) :
    ∃ V : ℝ, ∀ A : ℝ → ℝ, LogGrowth A α B L →
      ∃ t : ℝ, L+ξ ≤ t ∧ t ≤ V ∧ A t-A (t-ξ) ≤ γ ∧ δ/2 ≤ A (t+δ)-A t := by
  obtain ⟨U,hu⟩ := slow_window_exists hξ hg B L
  obtain ⟨V,hv⟩ := first_fast_step ha hξ hδ hδ' B L U
  refine ⟨V,?_⟩
  intro A h
  obtain ⟨s,hs,hs',hh⟩ := hu A h
  obtain ⟨t,ht,ht',he,hf⟩ := hv A h s hs hs' hh
  exact ⟨t,hs.trans ht,ht',by linarith only [hξ',he (t-ξ) le_rfl (sub_le_self t hξ.le)],hf⟩

end FPP3
