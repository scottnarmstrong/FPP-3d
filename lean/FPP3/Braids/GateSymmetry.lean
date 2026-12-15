module

public import FPP3.Braids.GatedWinner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exchange of the two gated competitors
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem capProfile_reverse (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a b : ℚ)
    (c₀ : ℝ) (x : BraidSpace) :
    capProfile X ℓ q p a b (-c₀) x + c₀ = capProfile X ℓ p q a b c₀ x := by
  unfold capProfile
  apply le_antisymm
  · have h₁ := min_le_left (arrivalPrice X ℓ q a x) (arrivalPrice X ℓ p a x + -c₀)
    have h₂ := min_le_right (arrivalPrice X ℓ q a x) (arrivalPrice X ℓ p a x + -c₀)
    rcases min_choice (arrivalPrice X ℓ p a x) (arrivalPrice X ℓ q a x+c₀) with h|h <;>
      rw [h] <;> linarith only [h₁,h₂]
  have h₁ := min_le_left (arrivalPrice X ℓ p a x) (arrivalPrice X ℓ q a x + c₀)
  have h₂ := min_le_right (arrivalPrice X ℓ p a x) (arrivalPrice X ℓ q a x + c₀)
  rcases min_choice (arrivalPrice X ℓ q a x) (arrivalPrice X ℓ p a x + -c₀) with h|h <;>
    rw [h] <;> linarith only [h₁,h₂]

theorem comparisonCap_reverse (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R)
    (p q : BraidSpace) (a b : ℚ) (c₀ : ℝ) :
    comparisonCap X ℓ q p a b (-c₀) R + c₀ = comparisonCap X ℓ p q a b c₀ R := by
  have hp := comparisonCap_attained hX hℓ p q a b c₀ hR
  have hq := comparisonCap_attained hX hℓ q p a b (-c₀) hR
  obtain ⟨x,hx,hx'⟩ := hp.1
  obtain ⟨y,hy,hy'⟩ := hq.1
  apply le_antisymm
  · exact (add_le_add (hq.2 (mem_image_of_mem _ hx)) le_rfl).trans_eq
      ((capProfile_reverse _ _ _ _ _ _ _ _).trans hx')
  · rw [← hy',capProfile_reverse]
    exact hp.2 (mem_image_of_mem _ hy)

theorem leadWeight_shift (a' b' : Prop) (u v c d : ℝ) :
    leadWeight a' b' (u+d) (v+d) (c+d) = leadWeight a' b' u v c := by
  have hl : u+d ≤ c+d ↔ u ≤ c := by constructor <;> intro h <;> linarith
  have ht : u+d < v+d ↔ u < v := by constructor <;> intro h <;> linarith
  have hi : (a' ∧ u+d ≤ c+d ∧ (¬b' ∨ u+d < v+d)) ↔
      (a' ∧ u ≤ c ∧ (¬b' ∨ u < v)) := by rw [hl,ht]
  unfold leadWeight
  split
  · rename_i h
    rw [ite_eq_left (hi.mp h)]
  rename_i h
  rw [ite_eq_right (h ∘ hi.mpr)]

end FPP3
