module

public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.CriticalPressure
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A pressure inequality on grids of slow-record width
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {m : ℕ} {X : Setting m} {a b C n D R : ℝ}
variable {F : ℝ → Ω → ℝ} {M : SlowParameters} {L : ℕ → ℝ}

theorem slow_chain_allowance (hm : 1 ≤ m) (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : SlowEnvelope P F M L) (hs : 0 < s) (hR : 0 < R) (hδ : 0 < δ) :
    ∀ᶠ j in atTop, ∃ N : ℕ, 1 ≤ N ∧
      Integrable (chainReward X b N (s*L j) (slowScale M j (L j)) R) X.P ∧
      (N : ℝ) * (-δ) ≤
        ∫ ω, chainReward X b N (s*L j) (slowScale M j (L j)) R ω ∂X.P := by
  obtain ⟨C,hC,he⟩ := pressure_mean hm hX hb
  filter_upwards [slow_slab_logs h (mul_pos hR hC) hs hδ,
    (Tendsto.const_mul_atTop hs (tendsto_slow_length h)).eventually
      (eventually_gt_atTop 2)] with j hj ht
  let N := ⌈s * L j⌉₊
  have hp := mul_pos hs (slow_length_pos h j)
  have hl : s * L j ≤ N := Nat.le_ceil _
  have hu : (N : ℝ) ≤ s * L j + 1 := (Nat.ceil_lt_add_one hp.le).le
  have hN : 1 ≤ N := Nat.one_le_of_lt (by exact_mod_cast hp.trans_le hl)
  obtain ⟨hi,hf⟩ := he _ N ht hl hu
  exact ⟨N,hN,chain_expectation hR (slowScale_pos h.1 _ (slow_length_pos h j)) hi hf hj⟩

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {X : Setting 2} {a b C n D R W : ℝ} {i j : ℕ} {l : ℤ}
    {p : CubePair 2} {v : Pt 2 × Pt 2 → ℝ} {u w : Pt 2}
    {k k' : BraidLabel}
variable {m : BraidLabel → ℝ}
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.Slab
variable {F : ℝ → Ω → ℝ} {M : SlowParameters} {L : ℕ → ℝ}

theorem slow_grid_width (h : SlowEnvelope P F M L)
    (hs : 0 < s) (r : ℝ) :
    ∀ᶠ j in atTop, 4 * √2 * (r*slowWidth M j (L j)) ≤ s*L j / 128 := by
  have he := (slow_width_ratio h).const_mul (4*√2*r)
  rw [mul_zero] at he
  filter_upwards [he.eventually (ge_mem_nhds (by positivity : 0 < s/128))] with j hj
  rw [← mul_div_assoc,div_le_iff₀ (slow_length_pos h j)] at hj
  linarith only [hj]

theorem slow_pressure (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : SlowEnvelope P F M L) (hs : 0 < s) (hr : 0 < r)
    (hR : 0 < R) (hδ : 0 < δ) :
    ∀ᶠ j in atTop, ∀ m : BraidLabel → ℝ, (∀ a, 0 ≤ m a) → Summable m →
      FreeJumpBound X (s*L j) (r*slowWidth M j (L j)) (slowScale M j (L j)) R m →
        exp (-δ) ≤ ∑' a, m a := by
  filter_upwards [slow_grid_width h hs r,
    slow_chain_allowance (by decide : 1 ≤ 2) hX hb h hs hR hδ] with j hj he
  obtain ⟨N,hN,hi,hl⟩ := he
  have hp := slow_length_pos h j
  have hw := mul_pos hr (slowWidth_pos h.1 j hp)
  have ht := mul_pos hs hp
  exact fun _ hm hm' hh => slab_pressure hb ht hw (by linarith only [hj,ht]) hR
    (slowScale_pos h.1 j hp) hN hi hl hm hm' hh

end

end FPP3
