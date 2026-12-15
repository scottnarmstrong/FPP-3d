module

public import FPP3.Braids.ChainExpectation
public import FPP3.Braids.CriticalSlabLogs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A negligible per-step error on sufficiently long critical chains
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
variable {m : ℕ} {X : Setting m} {a b C n D R : ℝ}
variable {F : ℝ → Ω → ℝ} {M : ℝ} {L : ℕ → ℝ}

theorem chain_allowance (hm : 1 ≤ m) (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : CriticalRecords P F M L) (hs : 0 < s) (hR : 0 < R) (hδ : 0 < δ) :
    ∀ᶠ j in atTop, ∃ N : ℕ, 1 ≤ N ∧
      Integrable (chainReward X b N (s*L j) (recordScale M j (L j)) R) X.P ∧
      (N : ℝ) * (-δ) ≤
        ∫ ω, chainReward X b N (s*L j) (recordScale M j (L j)) R ω ∂X.P := by
  obtain ⟨C,hC,he⟩ := pressure_mean hm hX hb
  filter_upwards [critical_slab_logs h (mul_pos hR hC) hs hδ,
    (Tendsto.const_mul_atTop hs (tendsto_critical_length h)).eventually
      (eventually_gt_atTop 2)] with j hj ht
  let N := ⌈s * L j⌉₊
  have hp := mul_pos hs (critical_length_pos h j)
  have hl : s * L j ≤ N := Nat.le_ceil _
  have hu : (N : ℝ) ≤ s * L j + 1 := (Nat.ceil_lt_add_one hp.le).le
  have hN : 1 ≤ N := Nat.one_le_of_lt (by exact_mod_cast hp.trans_le hl)
  obtain ⟨hi,hf⟩ := he _ N ht hl hu
  exact ⟨N,hN,chain_expectation hR (recordScale_pos h.1 _ (critical_length_pos h j)) hi hf hj⟩

end FPP3
