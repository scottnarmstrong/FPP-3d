module

public import FPP3.Braids.ShellSummation
public import FPP3.Braids.InwardError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing through an accumulation of rational shell cuts
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}


def ShellSubadditive (F : ℚ → ℚ → ℝ) (a b r : ℚ) (L : ℝ) :=
  TimeSubadditive F a b ∧
  (∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ u v : ℚ, a ≤ u → u < v → v ≤ b → (v:ℝ)-u ≤ δ → F u v ≤ ε) ∧
  ∀ (j : ℕ) (σ : Bool) (u v : ℚ), a ≤ u → v ≤ b → OnShell r j σ u v →
    F u v ≤ L * shellPower (shellRadius r j)

theorem ShellSubadditive.finite (h : ShellSubadditive F a b r L) (hr : 0 < r)
    (hL : 0 ≤ L) (hε : 0 ≤ ε)
    (he : TimeCeiling F a b (-shellRadius r (j+n)) (shellRadius r (j+n)) ε) :
    TimeCeiling F a b (-shellRadius r j) (shellRadius r j)
      (L * (shellSeries * shellPower (shellRadius r j)) + ε) := by
  have hp (m : ℕ) := shellPower_nonneg (shellRadius_cast_pos hr m).le
  have hl (m : ℕ) := mul_nonneg hL (mul_nonneg shellSeries_pos.le (hp m))
  induction n generalizing j with
  | zero => exact he.enlarge (le_add_of_nonneg_left (hl j))
  | succ n ih =>
    rw [show j+n.succ = j+1+n by omega] at he
    have hu := TimeCeiling.shell h.1 (add_nonneg (hl _) hε) (mul_nonneg hL (hp j))
      (ih he) (h.2.2 j)
    exact hu.enlarge (by linarith only [mul_le_mul_of_nonneg_left (shellPower_step hr j) hL])

theorem ShellSubadditive.bound (h : ShellSubadditive F a b r L) (hr : 0 < r)
    (hL : 0 ≤ L) (j : ℕ) :
    TimeCeiling F a b (-shellRadius r j) (shellRadius r j)
      (L * (shellSeries * shellPower (shellRadius r j))) := by
  intro u v ha huv hb hs ht
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨δ,hδ,hh⟩ := h.2.1 ε hε
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  obtain ⟨n,hn⟩ := (dyadicSize_tendsto.eventually
    (gt_mem_nhds (show (0:ℝ) < δ * r / 2 by positivity))).exists
  have he : 2 * (shellRadius r (j+n) : ℝ) ≤ δ := by
    rw [shellRadius_cast,← mul_div_assoc,div_le_iff₀ hp]
    have hl := (dyadicSize_antitone (Nat.le_add_left n j)).trans (le_of_lt hn)
    linarith only [hl]
  refine h.finite hr hL hε.le (j:=j) (n:=n) ?_ u v ha huv hb hs ht
  intro l m hl hlm hm hl' hm'
  have hu : -(shellRadius r (j+n):ℝ) ≤ l := by exact_mod_cast hl'
  have hv : (m:ℝ) ≤ (shellRadius r (j+n):ℝ) := by exact_mod_cast hm'
  exact hh l m hl hlm hm (by linarith only [he,hu,hv])

end FPP3
