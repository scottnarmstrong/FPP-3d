module

public import FPP3.Braids.HatMotion
public import FPP3.Braids.AvailableWinner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The contribution from a strict first-family winner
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


noncomputable def winnerDefect (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ)
    (w : RationalTrajectory) (X : RationalField) (c₀ : ℝ) : ℝ :=
  if freeMinimum X ℓ p - freeMinimum X ℓ q < c₀ then
    -hatDot N j ℓ p e₀ w - gatedWinner N j ℓ p q e₀ c₀ R d₀ B X
  else 0

def WinnerWindow (X : RationalField) (N j : ℕ) (ℓ : ℝ) (p : BraidSpace)
    (R d₀ B : ℝ) (w : RationalTrajectory) : Prop :=
  RegularField X ∧ (∃ K, UnitEnvelope X K) ∧ UniqueFree X ℓ p w ∧
  ControlledWindow X ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B ∧
  ‖w (hatTime N (j-1))‖ ≤ R

theorem WinnerWindow.defect_abs (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hd : 0 ≤ d₀) (q : BraidSpace) (c₀ : ℝ) :
    |winnerDefect N j ℓ p q e₀ R d₀ B w X c₀| ≤ 3*(N:ℝ)*d₀ := by
  obtain ⟨hX,⟨K,h⟩,hu,hc,hx⟩ := hw
  unfold winnerDefect
  split
  · have hs := hc.1.hat_abs hN hj hj' he
      (hu.1.profiles hX.1 hX.2.1 h hℓ (hatTime_mem hN _)).2 hx ℓ p
    have hg := gatedPair_abs N j ℓ p q e₀ c₀ R d₀ B (X,X)
    have hh := hc.1.family_abs hX (zero_le_one.trans hℓ) hN hj hj' he hd
    refine (abs_sub _ _).trans ?_
    rw [abs_neg]
    exact (add_le_add hs (hg.trans (add_le_add (hh q p (-c₀)) (hh p q c₀)))).trans_eq (by ring)
  rw [abs_zero]
  positivity

theorem WinnerWindow.defect_rival (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hB : 0 ≤ B) (hp : ‖p‖ ≤ R)
    (hv : winnerDefect N j ℓ p q e₀ R d₀ B w X c₀ ≠ 0) :
    freeMinimum X ℓ p - freeMinimum X ℓ q < c₀ ∧ |c₀| ≤ ℓ * dist p q ∧
    c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q) ≤ B/50 ∧
    ∃ w' : RationalTrajectory, dist (w (hatTime N (j-1))) (w' (hatTime N (j-1))) < d₀/2 ∧
      FreeNear X ℓ q (B/50) w' ∧
      Disjoint (trackGraph 0 (hatTime N (j-1)) w) (trackGraph 0 (hatTime N (j-1)) w') := by
  obtain ⟨hX,⟨K,h⟩,hu,hc,hx⟩ := hw
  unfold winnerDefect at hv
  split at hv
  · rename_i ht
    refine ⟨ht,hc.excluded hu.1 hX h hℓ (hatTime_mem hN _) hp hx ht (fun hz => hv ?_)⟩
    rw [hu.available hc hX h hℓ hN hB ht hz,sub_self]
  exact (hv rfl).elim

end FPP3
