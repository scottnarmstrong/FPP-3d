module

public import FPP3.Braids.SlabPressure
public import FPP3.Braids.ChainAllowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The asymptotic row-pressure inequality at critical records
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
variable {X : Setting 2} {a b C n D R W : ℝ} {i j : ℕ} {l : ℤ}
    {p : CubePair 2} {v : Pt 2 × Pt 2 → ℝ} {u w : Pt 2}
    {k k' : BraidLabel}
variable {m : BraidLabel → ℝ}
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.Slab
variable {F : ℝ → Ω → ℝ} {M : ℝ} {L : ℕ → ℝ}

theorem critical_grid_width (h : CriticalRecords P F M L)
    (hs : 0 < s) (r : ℝ) :
    ∀ᶠ j in atTop, 4 * √2 * (r*recordWidth M j (L j)) ≤ s*L j / 128 := by
  have he := (critical_width_ratio h).const_mul (4*√2*r)
  rw [mul_zero] at he
  filter_upwards [he.eventually (ge_mem_nhds (by positivity : 0 < s/128))] with j hj
  rw [← mul_div_assoc,div_le_iff₀ (critical_length_pos h j)] at hj
  linarith only [hj]

theorem critical_pressure (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : CriticalRecords P F M L) (hs : 0 < s) (hr : 0 < r)
    (hR : 0 < R) (hδ : 0 < δ) :
    ∀ᶠ j in atTop, ∀ m : BraidLabel → ℝ, (∀ a, 0 ≤ m a) → Summable m →
      FreeJumpBound X (s*L j) (r*recordWidth M j (L j)) (recordScale M j (L j)) R m →
        exp (-δ) ≤ ∑' a, m a := by
  filter_upwards [critical_grid_width h hs r,
    chain_allowance (by decide : 1 ≤ 2) hX hb h hs hR hδ] with j hj he
  obtain ⟨N,hN,hi,hl⟩ := he
  have hp := critical_length_pos h j
  have hw := mul_pos hr (recordWidth_pos h.1 j hp)
  have ht := mul_pos hs hp
  exact fun _ hm hm' hh => slab_pressure hb ht hw (by linarith only [hj,ht]) hR
    (recordScale_pos h.1 j hp) hN hi hl hm hm' hh

end FPP3
