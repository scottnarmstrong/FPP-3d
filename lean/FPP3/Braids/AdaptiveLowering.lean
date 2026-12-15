module

public import FPP3.Braids.BoxStrategies
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform domination for two strengths at every smaller record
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}


theorem StrengthBudget.strategies (h : StrengthBudget ρ u D M m)
    (hr : ρ ≤ 1/3) (hn : N * exp (-u) ≤ 1/10) :
    ∃ (H₁ B₁ : Bool → ℝ) (p₀ : ℝ), TwoStrengths D H₁ B₁ ∧ B₁ false ≤ M ∧ 0 < p₀ ∧
    ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν → ∀ i, NearRecord ν ρ i →
      let Q := gaugeEnvelope ν ρ (stepSize i)
      BoxStrategy ν (i.val.2-i.val.1) (√(stepSize i*Q)) Q H₁ B₁ p₀ N m := by
  obtain ⟨H,B,p,hb,hm,hp,hh⟩ := h
  have ht := lt_min hp zero_lt_one
  refine ⟨H,B,loweringMass (min p 1) N,hb,hm,loweringMass_pos ht _,?_⟩
  intro ν hν i hi
  let Q := gaugeEnvelope ν ρ (stepSize i)
  have he := stepSize_pos i
  have hQ : 0 < Q := gaugeEnvelope_pos hν hr he hi.1
  have hw : 0 < √(stepSize i * Q) := by positivity
  have hw' : (√(stepSize i * Q))^2 = (↑(i.val.2-i.val.1):ℝ)*Q := by
    rw [stepSize_rat,Real.sq_sqrt (by positivity)]
  refine box_strategy hν (sub_pos.mpr i.property) hw hQ hw' ht (min_le_right _ _)
    (exp_pos _).le hn ?_
  intro R hR t z b
  obtain ⟨ha,hf⟩ := (hh ν hν i hi R hR).world hν t z b
  exact ⟨(min_le_left _ _).trans ha,hf⟩

theorem adaptive_lowering (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hf : PowerBound f) (hf' : ∀ᶠ t : ℝ in atTop, 1 ≤ f t)
    (hg : PowerBound g) (hm : PowerBound (fun t => (M' t:ℝ))) :
    ∃ G : ℝ → ℝ, PowerBound G ∧
    ∀ᶠ t : ℝ in atTop, ∀ N : ℕ, N * exp (-g t) ≤ 1/10 →
      ∃ (H₁ B₁ : Bool → ℝ) (p₀ : ℝ), TwoStrengths (f t) H₁ B₁ ∧ B₁ false ≤ G t ∧ 0 < p₀ ∧
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν → ∀ i, NearRecord ν ρ i →
        let Q := gaugeEnvelope ν ρ (stepSize i)
        BoxStrategy ν (i.val.2-i.val.1) (√(stepSize i*Q)) Q H₁ B₁ p₀ N (M' t) := by
  obtain ⟨G,hG,h⟩ := uniform_strengths hρ hr hf hf' hg hm
  exact ⟨G,hG,h.mono (fun _ ht _ hn => ht.strategies hr hn)⟩

end FPP3
