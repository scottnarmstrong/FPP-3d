module

public import FPP3.Braids.IncrementSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent row weights along a deterministic label path
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {m : BraidLabel → ℝ} {Y : Fin N → Ω → E}
    {S : Finset (Fin N → BraidLabel)}
    {g : Fin N → (Fin N → BraidLabel) → E → ℝ≥0∞}

theorem independent_weights (hY : ∀ i, Measurable (Y i)) (hi : iIndepFun Y P)
    (hg : ∀ i k, Measurable (g i k)) (hm : ∀ a, 0 ≤ m a)
    (he : ∀ k ∈ S, ∀ i, (∫⁻ ω, g i k (Y i ω) ∂P) ≤ ENNReal.ofReal (m (increments k i)))
    (k : Fin N → BraidLabel) (hk : k ∈ S) :
    (∫⁻ ω, ∏ i : Fin N, g i k (Y i ω) ∂P) ≤ ENNReal.ofReal (∏ i : Fin N, m (increments k i)) := by
  let G := fun i ω => g i k (Y i ω)
  have hc : iIndepFun G P := hi.comp (fun i => g i k) (fun i => hg i k)
  have hG (i) : Measurable (G i) := (hg i k).comp (hY i)
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun _ _ hc hG,
    ENNReal.ofReal_prod_of_nonneg fun _ _ => hm _]
  exact Finset.prod_le_prod (fun i _ => he k hk i)

end FPP3
