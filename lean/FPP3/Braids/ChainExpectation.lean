module

public import FPP3.Braids.PressureMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The sign and scale of the chain exponent
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {m : ℕ} {X : Setting m} {a b C n D R : ℝ}

noncomputable def chainReward (X : Setting m) (b : ℝ) (N : ℕ) (s Q R : ℝ) (ω : X.Ω) : ℝ :=
  R * (N*s - X.F b N s 0 ω) / Q

theorem chain_expectation (hR : 0 < R) (hQ : 0 < Q)
    (hi : Integrable (X.F b N s 0) X.P)
    (hm : (∫ ω, X.F b N s 0 ω ∂X.P) - N*s ≤ N * (C * log (2+s)^2))
    (hc : R*C * log (2+s)^2 ≤ δ * Q) :
    Integrable (chainReward X b N s Q R) X.P ∧
      (N : ℝ) * (-δ) ≤ ∫ ω, chainReward X b N s Q R ω ∂X.P := by
  have he : Integrable (fun ω => N*s - X.F b N s 0 ω) X.P :=
    (integrable_const _).sub hi
  refine ⟨(he.const_mul R).div_const Q,?_⟩
  unfold chainReward
  rw [integral_div,integral_const_mul,integral_sub (integrable_const _) hi,
    integral_const,probReal_univ,one_smul,le_div_iff₀ hQ]
  have h₁ := mul_le_mul_of_nonneg_left hm hR.le
  have h₂ := mul_le_mul_of_nonneg_left hc (Nat.cast_nonneg N)
  linarith only [h₁,h₂]

end FPP3
