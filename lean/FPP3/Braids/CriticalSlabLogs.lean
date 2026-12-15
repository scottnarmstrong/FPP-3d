module

public import FPP3.Braids.RecordGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slab logarithms are negligible on the critical amplitude scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}

theorem critical_slab_logs (h : CriticalRecords P F M L)
    (hC : 0 < C) (hs : 0 < s) (hε : 0 < ε) :
    ∀ᶠ j in atTop, C * log (2 + s * L j) ^ 2 ≤ ε * recordScale M j (L j) := by
  obtain ⟨N,hN⟩ := exists_nat_gt s
  have hn : (0:ℝ) < N := hs.trans hN
  have hn' : 1 ≤ N := Nat.one_le_of_lt (by exact_mod_cast hn)
  have he := eventual_slab_logs hn' hC (by norm_num : (0:ℝ) < 3/10)
  filter_upwards [(tendsto_critical_length h).eventually he,
    (Tendsto.const_mul_atTop hε (tendsto_recordAmplitude h.1)).eventually
      (eventually_ge_atTop 1)] with j hj ha
  have hl := critical_length_pos h j
  have h₁ := log_le_log (by positivity : 0 < 2 + s * L j)
    (add_le_add le_rfl (mul_le_mul_of_nonneg_right hN.le hl.le))
  have h₂ := pow_le_pow_left₀ (log_nonneg (by linarith [mul_pos hs hl] : 1 ≤ 2 + s * L j)) h₁ 2
  rw [recordScale,← mul_assoc]
  apply le_trans _ (hj ha (criticalIndex_bounds j).1).2
  exact mul_le_mul (le_mul_of_one_le_right hC.le (by exact_mod_cast hn')) h₂
    (sq_nonneg _) (by positivity)

end FPP3
