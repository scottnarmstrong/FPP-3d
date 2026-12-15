module

public import FPP3.Braids.EligibleGates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Competition statistics after matching the two families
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
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


def WinnerPair (X : RationalField) (N j : ℕ) (ℓ : ℝ) (p q : BraidSpace) (R d₀ B : ℝ)
    (w w' : RationalTrajectory) : Prop :=
  WinnerWindow X N j ℓ p R d₀ B w ∧ WinnerWindow X N j ℓ q R d₀ B w' ∧
  ‖p‖ ≤ R ∧ ‖q‖ ≤ R

theorem WinnerPair.swap (h : WinnerPair X N j ℓ p q R d₀ B w w') :
    WinnerPair X N j ℓ q p R d₀ B w' w :=
  ⟨h.2.1,h.1,h.2.2.2,h.2.2.1⟩

theorem PriceMatch.response (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B) (e₀ : BraidSpace) :
    familyResponse N j ℓ p' q' e₀ (c₀+C-D) R d₀ B Y =
      familyResponse N j ℓ p q e₀ c₀ R d₀ B X := by
  let a := hatTime N (j-1)
  let b := hatTime N (j+1)
  obtain ⟨⟨hX,⟨K,hx⟩,h₁,hu,h₁'⟩,⟨_,_,h₂,_,h₂'⟩,hp₀,hq₀⟩ := hw
  obtain ⟨⟨hY,⟨H,hy⟩,h₃,hu',h₃'⟩,⟨_,_,h₄,_,h₄'⟩,hp₁,hq₁⟩ := hz
  have ha := hatTime_mem hN (j-1)
  have hab := (hatTime_cut hN hj).2.2.le
  let T := comparisonCap X ℓ p q a b c₀ R + B
  have ht := hu.cap_upper hX hx hℓ ha h₁.1 h₂.1 h₁' h₂' c₀
  have ht₁ : T ≤ freeMinimum X ℓ p + 4*B := by
    dsimp [T,a,b]
    linarith only [ht.trans (min_le_left _ _),hB]
  have ht₂ : T-c₀ ≤ freeMinimum X ℓ q + 4*B := by
    dsimp [T,a,b]
    linarith only [ht.trans (min_le_right _ _),hB]
  refine hp.responses hq hB hc hX hY (zero_le_one.trans hℓ) hN hj hj' hu hu'
    hp₀ hp₁ hq₀ hq₁ ht₁ ht₂ e₀ rfl ?_
  have hl := hp.cap_le hq hB hX hY hx hℓ ha hab hu h₁.1 h₂.1 h₁' h₂' c₀
  have hr := hp.symm.cap_le hq.symm hB hY hX hy hℓ ha hab hu' h₃.1 h₄.1 h₃' h₄' (c₀+C-D)
  rw [show c₀+C-D + -C - -D = c₀ by ring] at hr
  dsimp [T,a,b]
  linarith only [hl,hr]

end FPP3
