module

public import FPP3.Braids.IndependentWeights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An annealed upper bound from any pointwise path witness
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

theorem path_weight_sum (hY : ∀ i, Measurable (Y i)) (hi : iIndepFun Y P)
    (hg : ∀ i k, Measurable (g i k)) (hm : ∀ a, 0 ≤ m a)
    (he : ∀ k ∈ S, ∀ i, (∫⁻ ω, g i k (Y i ω) ∂P) ≤ ENNReal.ofReal (m (increments k i)))
    (hs : Summable m) {A : Ω → ℝ}
    (hA : ∀ᵐ ω ∂P, ∃ k ∈ S, ENNReal.ofReal (exp (A ω)) ≤ ∏ i : Fin N, g i k (Y i ω)) :
    (∫⁻ ω, ENNReal.ofReal (exp (A ω)) ∂P) ≤ ENNReal.ofReal ((∑' a, m a) ^ N) := by
  let G := fun k ω => ∏ i : Fin N, g i k (Y i ω)
  have hc (k) : Measurable (G k) :=
    Finset.measurable_prod _ fun i _ => (hg i k).comp (hY i)
  have hh : (∫⁻ ω, ENNReal.ofReal (exp (A ω)) ∂P) ≤ ∫⁻ ω, ∑ k ∈ S, G k ω ∂P := by
    refine lintegral_mono_ae ?_
    filter_upwards [hA] with ω hω
    obtain ⟨k,hk,h⟩ := hω
    exact h.trans (Finset.single_le_sum (f := fun k => G k ω) (fun _ _ => bot_le) hk)
  refine hh.trans ?_
  rw [lintegral_finsetSum' _ fun k _ => (hc k).aemeasurable]
  refine le_trans ?_ (ENNReal.ofReal_le_ofReal (increment_sum hm hs S))
  rw [ENNReal.ofReal_sum_of_nonneg fun _ _ => Finset.prod_nonneg (fun _ _ => hm _)]
  exact Finset.sum_le_sum (fun k hk => independent_weights hY hi hg hm he k hk)

end FPP3
