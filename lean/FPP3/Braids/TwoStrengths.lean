module

public import FPP3.Braids.SafetyGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two admissible strengths with a common lower bound for their probabilities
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
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}


def TwoStrengths (P : ℝ) (H₁ B₁ : Bool → ℝ) : Prop :=
  1 ≤ P ∧ 100*P ≤ H₁ true ∧ H₁ true ≤ B₁ true ∧ H₁ false = 20*B₁ true ∧ H₁ false ≤ B₁ false

theorem TwoStrengths.bounds (h : TwoStrengths D H₁ B₁) (b : Bool) :
    1 ≤ D ∧ 100*D ≤ H₁ true ∧ H₁ true ≤ H₁ b ∧ H₁ b ≤ B₁ b ∧ B₁ b ≤ B₁ false := by
  obtain ⟨hl,hu,ht,he,hf⟩ := h
  refine ⟨hl,hu,?_⟩
  cases b <;> constructor
  · linarith
  · exact ⟨hf,le_rfl⟩
  · exact le_rfl
  · exact ⟨ht,by linarith⟩

theorem BoxThresholds.pair (h : BoxThresholds ρ C K α T) (hm : 0 ≤ u) (hD : 1 ≤ D)
    (ht : T ≤ H₁ true) (hh : 100*D ≤ H₁ true)
    (he : H₁ false = 20 * B₁ true)
    (hb : ∀ b, B₁ b = safetyPrice ρ C K α m u (H₁ b)) :
    TwoStrengths D H₁ B₁ ∧ ∃ p₀ > 0, ∀ ν : ProbabilityMeasure RationalField,
      MomentLimit ν → ∀ i, NearRecord ν ρ i → ∀ R ≤ (2:ℝ)^m,
      BoxPrices (scaleLaw ν ρ i) R H₁ B₁ p₀ (exp (-u)) := by
  obtain ⟨_,hK,hα,hT,h₀⟩ := h
  have h₁ (b) : H₁ b ≤ B₁ b := by
    rw [hb]
    exact (le_add_of_nonneg_right zero_le_one).trans (safetyPrice_ge _ _ _ _ _ _ _)
  have hc : TwoStrengths D H₁ B₁ := ⟨hD,hh,h₁ _,he,h₁ _⟩
  refine ⟨hc,exp (-(K*(B₁ false)^α)),exp_pos _,?_⟩
  intro ν hν i hi R hR b
  obtain ⟨_,_,hl,ha,hf⟩ := hc.bounds b
  obtain ⟨hp,hq⟩ := h₀ ν hν i hi m R u (H₁ b) hR hm (ht.trans hl)
  rw [← hb b] at hq
  refine ⟨le_trans ?_ hp,hq⟩
  exact exp_le_exp.mpr (neg_le_neg (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by linarith only [hT,ht,hl]) (ha.trans hf) hα.le) hK.le))

end FPP3
