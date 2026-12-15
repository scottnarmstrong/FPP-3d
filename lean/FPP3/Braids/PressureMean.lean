module

public import FPP3.Braids.PressureLogs
public import IsotropicVariance.Paper.Closing.Main
public import IsotropicVariance.Paper.Proofs.Classical.Final
public import IsotropicVariance.Paper.Proofs.SmallMean.Direct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Expected cost of the independent slab chain
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {m : ℕ} {X : Setting m} {a b C n D R : ℝ}

theorem pressure_mean (hm : 1 ≤ m) (hX : X.IsNormalized) (hb : X.IsUpperBound b) :
    ∃ C : ℝ, 0 < C ∧ ∀ (s : ℝ) (N : ℕ), 2 < s → s ≤ N → (N : ℝ) ≤ s+1 →
      Integrable (X.F b N s 0) X.P ∧
        (∫ ω, X.F b N s 0 ω ∂X.P) - N*s ≤ N * (C * log (2+s)^2) := by
  obtain ⟨A,hA,hcl⟩ := Proofs.Classical.classicalBoundsStatement_holds m hm X hX
  obtain ⟨B,hB,_,hcol⟩ := Closing.slabStatement_holds m hm X hX b hb
  refine ⟨4*(A+4*B),by positivity,?_⟩
  intro s N hs hl hu
  obtain ⟨hp,hp',he⟩ := pressure_log_bounds hs hl hu
  have hn : (1:ℝ) ≤ N := by linarith
  have hN : 1 ≤ N := by exact_mod_cast hn
  have hN' := zero_lt_one.trans_le hn
  obtain ⟨h₁,h₂⟩ := hcol N s 0 hN hs
  have hw := zero_lt_one.trans_le hp'
  obtain ⟨hi,hh⟩ := Proofs.SmallMean.integrable_F_of_columns X (by positivity) h₁ h₂
  refine ⟨hi,?_⟩
  have h₃ := (hcl _ hp).2.2.trans
    (mul_le_mul_of_nonneg_left (pressure_sqrt_bound hs hl hu) hA.le)
  have h₄ := mul_le_mul_of_nonneg_left he
    (show 0 ≤ (N:ℝ)*(A+4*B) by positivity)
  linarith only [hh,h₃,h₄]

end FPP3
