module

public import FPP3.Braids.PathWeightSum
public import FPP3.Braids.ExponentialTangent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pressure from independent row weights and a path with small mean cost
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
variable {m : BraidLabel → ℝ} {Y : Fin N → Ω → E}
    {S : Finset (Fin N → BraidLabel)}
    {g : Fin N → (Fin N → BraidLabel) → E → ℝ≥0∞}

theorem row_pressure (hN : 1 ≤ N)
    (hY : ∀ i, Measurable (Y i)) (hi : iIndepFun Y P)
    (hg : ∀ i k, Measurable (g i k)) (hm : ∀ a, 0 ≤ m a)
    (he : ∀ k ∈ S, ∀ i, (∫⁻ ω, g i k (Y i ω) ∂P) ≤ ENNReal.ofReal (m (increments k i)))
    (hs : Summable m) {A : Ω → ℝ}
    (hA : ∀ᵐ ω ∂P, ∃ k ∈ S, ENNReal.ofReal (exp (A ω)) ≤ ∏ i : Fin N, g i k (Y i ω))
    (hI : Integrable A P) (hL : (N:ℝ) * (-δ) ≤ ∫ ω, A ω ∂P) :
    exp (-δ) ≤ ∑' a, m a := by
  have ht : 0 ≤ ∑' a, m a := tsum_nonneg hm
  have hh := (exponential_tangent hI hL).trans (path_weight_sum hY hi hg hm he hs hA)
  rw [Real.exp_nat_mul] at hh
  exact le_of_pow_le_pow_left₀ (Nat.ne_of_gt hN) ht
    ((ENNReal.ofReal_le_ofReal_iff (pow_nonneg ht N)).mp hh)

end FPP3
