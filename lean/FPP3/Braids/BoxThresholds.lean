module

public import FPP3.Braids.BoxProbabilities
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform prices for forcing a crossing at a prescribed strength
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}


noncomputable def safetyPrice (ρ C K α : ℝ) (m : ℕ) (u H : ℝ) : ℝ :=
  H + 1 + |enlargedBudget ρ C (K*H^α+u+5000) m 0|

theorem safetyPrice_ge (ρ C K α : ℝ) (m : ℕ) (u H : ℝ) :
    H+1 ≤ safetyPrice ρ C K α m u H := le_add_of_nonneg_right (abs_nonneg _)

theorem safetyPrice_tail (v u : ℝ) :
    5000*exp (-(v+u+5000)) ≤ exp (-u) * exp (-v) := by
  have he : (5000:ℝ) ≤ exp 5000 := by linarith only [Real.add_one_le_exp (5000:ℝ)]
  apply (mul_le_mul_of_nonneg_right he (exp_pos _).le).trans_eq
  rw [← exp_add,← exp_add]
  congr 1
  ring

def BoxThresholds (ρ C K α T : ℝ) : Prop :=
  0 < C ∧ 0 < K ∧ 0 < α ∧ 1 ≤ T ∧
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν → ∀ i, NearRecord ν ρ i →
  ∀ m : ℕ, ∀ R u H : ℝ, R ≤ (2:ℝ)^m → 0 ≤ u → T ≤ H →
    let P := (scaleLaw ν ρ i : Measure RationalField)
    exp (-(K*H^α)) ≤ P.real (ballCrossing 0 1 1 (-H)) ∧
    P.real (fastCheap 0 R (safetyPrice ρ C K α m u H)) ≤
      exp (-u) * P.real (ballCrossing 0 1 1 (-H))

theorem box_thresholds (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ C K α T, BoxThresholds ρ C K α T := by
  obtain ⟨C,hC,hc⟩ := fastCheap_tail hρ (by linarith only [hr])
  obtain ⟨K,α,hK,ha,hh⟩ := confined_tail hρ hr
  obtain ⟨T,ht⟩ := eventually_atTop.1 hh
  refine ⟨C,K,α,max 1 T,hC,hK,ha,le_max_left _ _,?_⟩
  intro ν hν i hi m R u H hR hu hH
  obtain ⟨hl,hh'⟩ := max_le_iff.mp hH
  have hp := ht H hh' ν hν i hi
  rw [neg_mul] at hp
  refine ⟨hp,?_⟩
  have h₀ : 0 < H := zero_lt_one.trans_le hl
  have hb : enlargedBudget ρ C (K*H^α+u+5000) m 0 < safetyPrice ρ C K α m u H := by
    unfold safetyPrice
    exact (le_abs_self _).trans_lt (lt_add_of_pos_left _ (by positivity))
  exact (hc _ (scale_model_step hν hr hi.1) _ _ _ _ hR (by positivity) hb).trans
    ((safetyPrice_tail _ _).trans (mul_le_mul_of_nonneg_left hp (exp_pos _).le))

end FPP3
